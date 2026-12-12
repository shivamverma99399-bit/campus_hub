import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/sample_events.dart';
import '../models/campus_event.dart';
import '../services/campus_hub_api.dart';

/// Central application state for CampusHub (events, filters, bookmarks, profile).
///
/// Connects to Serverpod via [CampusHubApi] when provided while retaining
/// clearly labelled sample fallback data for resilient preview and testing.
class CampusHubState extends ChangeNotifier {
  CampusHubState({
    CampusHubApi? api,
    List<CampusEvent>? initialEvents,
    StudentProfile? initialProfile,
    Set<int>? initialBookmarks,
    // ignore: prefer_initializing_formals
  }) : _api = api,
       _events = initialEvents ?? SampleEventsData.buildSampleEvents(),
       _profile = initialProfile ?? SampleEventsData.defaultStudentProfile,
       _bookmarkedIds = initialBookmarks ?? <int>{1, 4} {
    _api?.authListenable?.addListener(_handleAuthChanged);
  }

  final CampusHubApi? _api;

  List<CampusEvent> _events;
  List<CampusEvent>? _serverExploreResults;
  StudentProfile _profile;
  final Set<int> _bookmarkedIds;

  String _searchQuery = '';
  EventCategory? _selectedCategory;
  EventMode? _selectedMode;
  bool _upcomingOnly = true;
  int _activeTabIndex = 0;

  bool _isLoading = false;
  bool _isSyncedWithServer = false;
  String? _errorMessage;
  Timer? _searchDebounce;

  List<CampusEvent> get allEvents => List.unmodifiable(_events);
  StudentProfile get profile => _profile;
  Set<int> get bookmarkedIds => Set.unmodifiable(_bookmarkedIds);

  String get searchQuery => _searchQuery;
  EventCategory? get selectedCategory => _selectedCategory;
  EventMode? get selectedMode => _selectedMode;
  bool get upcomingOnly => _upcomingOnly;
  int get activeTabIndex => _activeTabIndex;

  bool get isLoading => _isLoading;
  bool get isSyncedWithServer => _isSyncedWithServer;
  bool get isAuthenticated => _api?.isAuthenticated ?? false;
  String? get errorMessage => _errorMessage;

  List<CampusEvent> get featuredEvents =>
      _events.where((e) => e.isFeatured).toList(growable: false);

  List<CampusEvent> get trendingHackathons => _events
      .where((e) => e.category == EventCategory.hackathons && e.isTrending)
      .toList(growable: false);

  List<CampusEvent> get upcomingEvents {
    final now = DateTime.now();
    final list = _events.where((e) => e.isUpcomingAt(now)).toList()
      ..sort((a, b) => a.eventDate.compareTo(b.eventDate));
    return list;
  }

  List<CampusEvent> get savedEvents => _events
      .where((e) => _bookmarkedIds.contains(e.id))
      .toList(growable: false);

  List<CampusEvent> get filteredEvents {
    if (_serverExploreResults != null) {
      return List.unmodifiable(_serverExploreResults!);
    }

    final now = DateTime.now();
    final query = _searchQuery.trim().toLowerCase();

    final results = _events.where((event) {
      if (_upcomingOnly && !event.isUpcomingAt(now)) {
        return false;
      }
      if (_selectedCategory != null && event.category != _selectedCategory) {
        return false;
      }
      if (_selectedMode != null && event.mode != _selectedMode) {
        return false;
      }
      if (query.isNotEmpty) {
        final haystack =
            '${event.title} ${event.organizingCollege} '
                    '${event.category.label} ${event.city}'
                .toLowerCase();
        if (!haystack.contains(query)) {
          return false;
        }
      }
      return true;
    }).toList()..sort((a, b) => a.eventDate.compareTo(b.eventDate));

    return results;
  }

  bool get hasActiveFilters =>
      _searchQuery.trim().isNotEmpty ||
      _selectedCategory != null ||
      _selectedMode != null ||
      !_upcomingOnly;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _api?.authListenable?.removeListener(_handleAuthChanged);
    super.dispose();
  }

  Future<void> initialize() async {
    await refreshEvents();
    if (_api != null && _api.isAuthenticated) {
      await _syncAuthenticatedUserData();
    }
  }

  Future<void> refreshEvents() async {
    final api = _api;
    if (api == null) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final fetched = await api.fetchEvents(upcomingOnly: false);
      if (fetched.isNotEmpty) {
        _events = fetched;
      }
      _serverExploreResults = null;
      _isSyncedWithServer = true;
      _isLoading = false;
      notifyListeners();
      await _fetchFilteredFromServer();
    } catch (error) {
      _isLoading = false;
      _isSyncedWithServer = false;
      _errorMessage = 'Using offline sample feed (server unreachable).';
      notifyListeners();
    }
  }

  Future<CampusEvent> loadEventDetails(CampusEvent fallback) async {
    final api = _api;
    if (api == null) return fallback;

    try {
      final fresh = await api.fetchEventById(fallback.id);
      if (fresh != null) {
        final index = _events.indexWhere((e) => e.id == fresh.id);
        if (index != -1) {
          _events = List<CampusEvent>.from(_events)..[index] = fresh;
          notifyListeners();
        }
        return fresh;
      }
    } catch (_) {
      // Keep fallback event if server fetch fails.
    }
    return fallback;
  }

  bool isBookmarked(int eventId) => _bookmarkedIds.contains(eventId);

  Future<void> toggleBookmark(int eventId) async {
    final wasBookmarked = _bookmarkedIds.contains(eventId);
    if (wasBookmarked) {
      _bookmarkedIds.remove(eventId);
    } else {
      _bookmarkedIds.add(eventId);
    }
    notifyListeners();

    final api = _api;
    if (api != null && api.isAuthenticated) {
      try {
        final savedOnServer = await api.toggleBookmark(eventId);
        if (savedOnServer) {
          _bookmarkedIds.add(eventId);
        } else {
          _bookmarkedIds.remove(eventId);
        }
        _errorMessage = null;
        notifyListeners();
      } catch (error) {
        // Revert optimistic update on failure.
        if (wasBookmarked) {
          _bookmarkedIds.add(eventId);
        } else {
          _bookmarkedIds.remove(eventId);
        }
        _errorMessage = 'Could not update bookmark on server.';
        notifyListeners();
      }
    }
  }

  void setActiveTab(int index) {
    if (_activeTabIndex == index) return;
    _activeTabIndex = index;
    notifyListeners();
  }

  void openExploreWith({
    EventCategory? category,
    String? query,
  }) {
    _selectedCategory = category;
    if (query != null) {
      _searchQuery = query;
    }
    _serverExploreResults = null;
    _activeTabIndex = 1;
    notifyListeners();
    _scheduleServerFilter();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    _serverExploreResults = null;
    notifyListeners();
    _scheduleServerFilter();
  }

  void setCategoryFilter(EventCategory? category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    _serverExploreResults = null;
    notifyListeners();
    _scheduleServerFilter();
  }

  void setModeFilter(EventMode? mode) {
    if (_selectedMode == mode) return;
    _selectedMode = mode;
    _serverExploreResults = null;
    notifyListeners();
    _scheduleServerFilter();
  }

  void setUpcomingOnly(bool value) {
    if (_upcomingOnly == value) return;
    _upcomingOnly = value;
    _serverExploreResults = null;
    notifyListeners();
    _scheduleServerFilter();
  }

  void resetFilters() {
    _searchQuery = '';
    _selectedCategory = null;
    _selectedMode = null;
    _upcomingOnly = true;
    _serverExploreResults = null;
    notifyListeners();
    _scheduleServerFilter();
  }

  Future<void> updateProfile(StudentProfile updated) async {
    _profile = updated;
    notifyListeners();

    final api = _api;
    if (api != null && api.isAuthenticated) {
      try {
        _profile = await api.updateProfile(updated);
        _errorMessage = null;
        notifyListeners();
      } catch (_) {
        _errorMessage = 'Profile saved locally; server sync failed.';
        notifyListeners();
      }
    }
  }

  Future<void> signOut() async {
    final api = _api;
    if (api == null) return;
    await api.signOut();
    _profile = SampleEventsData.defaultStudentProfile;
    _bookmarkedIds
      ..clear()
      ..addAll({1, 4});
    notifyListeners();
  }

  void _handleAuthChanged() {
    if (_api != null && _api.isAuthenticated) {
      unawaited(_syncAuthenticatedUserData());
    } else {
      _profile = SampleEventsData.defaultStudentProfile;
      notifyListeners();
    }
  }

  Future<void> _syncAuthenticatedUserData() async {
    final api = _api;
    if (api == null || !api.isAuthenticated) return;

    try {
      final results = await Future.wait<dynamic>([
        api.fetchBookmarkedEventIds(),
        api.fetchProfile(),
      ]);
      final ids = results[0] as List<int>;
      final remoteProfile = results[1] as StudentProfile;

      _bookmarkedIds
        ..clear()
        ..addAll(ids);
      _profile = remoteProfile;
      _errorMessage = null;
      notifyListeners();
    } catch (_) {
      _errorMessage = 'Signed in, but could not sync profile/bookmarks.';
      notifyListeners();
    }
  }

  void _scheduleServerFilter() {
    if (_api == null || !_isSyncedWithServer) return;
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: 220),
      () => unawaited(_fetchFilteredFromServer()),
    );
  }

  Future<void> _fetchFilteredFromServer() async {
    final api = _api;
    if (api == null || !_isSyncedWithServer) return;

    try {
      final fetched = await api.fetchEvents(
        searchQuery: _searchQuery.trim().isEmpty ? null : _searchQuery.trim(),
        categorySlug: _selectedCategory?.slug,
        mode: _selectedMode?.label,
        upcomingOnly: _upcomingOnly,
      );
      _serverExploreResults = fetched;
      notifyListeners();
    } catch (_) {
      // Keep client-side filtered results if server filter request fails.
    }
  }
}
