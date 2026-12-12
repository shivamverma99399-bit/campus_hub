// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../models/campus_event.dart';
import '../state/campus_hub_state.dart';
import '../theme/app_theme.dart';
import '../utils/date_formatters.dart';
import '../widgets/category_pill.dart';
import '../widgets/responsive_container.dart';
import 'event_details_screen.dart';

/// Profile tab: student details, college name, interest tags, saved events,
/// and Serverpod authentication sync.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.state,
    this.enableAuthSync = false,
  });

  final CampusHubState state;
  final bool enableAuthSync;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final profile = state.profile;
        final saved = state.savedEvents;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: ResponsiveContainer(
              maxWidth: 820,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Student Profile',
                        style: theme.textTheme.headlineMedium,
                      ),
                      OutlinedButton.icon(
                        onPressed: () =>
                            _showEditProfileSheet(context, profile),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.border),
                          backgroundColor: AppColors.surface,
                        ),
                        icon: const Icon(Icons.edit_outlined, size: 16),
                        label: const Text('Edit'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  if (enableAuthSync) ...[
                    _AccountSyncCard(
                      isAuthenticated: state.isAuthenticated,
                      isServerSynced: state.isSyncedWithServer,
                      onSignIn: () => _showSignInDialog(context),
                      onSignOut: state.signOut,
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Identity Card
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.inkPrimary.withValues(alpha: 0.04),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 58,
                              height: 58,
                              decoration: BoxDecoration(
                                color: AppColors.indigoSoft,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: AppColors.indigoBorder,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                profile.initials,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: AppColors.indigo,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    profile.fullName,
                                    style: theme.textTheme.headlineSmall,
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    profile.degreeAndYear,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    profile.email,
                                    style: theme.textTheme.labelSmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Divider(),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            const Icon(
                              Icons.school_outlined,
                              size: 18,
                              color: AppColors.indigo,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'College',
                                    style: theme.textTheme.labelSmall,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    profile.collegeName,
                                    style: theme.textTheme.titleMedium,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 18,
                              color: AppColors.inkMuted,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              profile.city,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        if (profile.interests.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          Text(
                            'Interests',
                            style: theme.textTheme.labelSmall,
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: profile.interests
                                .map((c) => CategoryBadge(category: c))
                                .toList(),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  // Saved Events Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Saved Events (${saved.length})',
                        style: theme.textTheme.headlineSmall,
                      ),
                      if (saved.isNotEmpty)
                        TextButton(
                          onPressed: () => state.setActiveTab(2),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.indigo,
                          ),
                          child: const Text('Open Saved tab'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (saved.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.bookmark_border_rounded,
                            color: AppColors.indigo,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'You have no saved events yet. Explore opportunities to bookmark your favorites.',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Column(
                      children: [
                        for (final event in saved) ...[
                          _CompactSavedTile(
                            event: event,
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => EventDetailsScreen(
                                  event: event,
                                  state: state,
                                ),
                              ),
                            ),
                            onRemove: () => state.toggleBookmark(event.id),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showSignInDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Sign in to CampusHub',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SignInWidget(
                  client: client,
                  onAuthenticated: () {
                    Navigator.of(dialogContext).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Signed in — syncing profile & bookmarks',
                        ),
                      ),
                    );
                  },
                  onError: (error) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Authentication failed: $error'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showEditProfileSheet(BuildContext context, StudentProfile profile) {
    final nameController = TextEditingController(text: profile.fullName);
    final collegeController = TextEditingController(text: profile.collegeName);
    final degreeController = TextEditingController(text: profile.degreeAndYear);
    final cityController = TextEditingController(text: profile.city);
    final selectedInterests = Set<EventCategory>.from(profile.interests);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Edit Student Profile',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'Full Name'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: collegeController,
                      decoration: const InputDecoration(
                        labelText: 'College Name',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: degreeController,
                      decoration: const InputDecoration(
                        labelText: 'Degree & Year',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: cityController,
                      decoration: const InputDecoration(labelText: 'City'),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Interests',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: EventCategory.values.map((category) {
                        final active = selectedInterests.contains(category);
                        return FilterChip(
                          label: Text(category.shortLabel),
                          selected: active,
                          selectedColor: AppColors.indigoSoft,
                          checkmarkColor: AppColors.indigo,
                          onSelected: (value) {
                            setSheetState(() {
                              if (value) {
                                selectedInterests.add(category);
                              } else {
                                selectedInterests.remove(category);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          final updated = profile.copyWith(
                            fullName: nameController.text.trim().isEmpty
                                ? profile.fullName
                                : nameController.text.trim(),
                            collegeName: collegeController.text.trim().isEmpty
                                ? profile.collegeName
                                : collegeController.text.trim(),
                            degreeAndYear: degreeController.text.trim().isEmpty
                                ? profile.degreeAndYear
                                : degreeController.text.trim(),
                            city: cityController.text.trim().isEmpty
                                ? profile.city
                                : cityController.text.trim(),
                            interests: selectedInterests.toList(),
                          );
                          state.updateProfile(updated);
                          Navigator.of(sheetContext).pop();
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.indigo,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Save Profile'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _AccountSyncCard extends StatelessWidget {
  const _AccountSyncCard({
    required this.isAuthenticated,
    required this.isServerSynced,
    required this.onSignIn,
    required this.onSignOut,
  });

  final bool isAuthenticated;
  final bool isServerSynced;
  final VoidCallback onSignIn;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isAuthenticated ? AppColors.indigoSoft : AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isAuthenticated ? AppColors.indigoBorder : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: isAuthenticated
                  ? AppColors.indigo
                  : AppColors.surfaceMuted,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              isAuthenticated
                  ? Icons.cloud_done_outlined
                  : Icons.cloud_outlined,
              size: 18,
              color: isAuthenticated ? Colors.white : AppColors.inkSecondary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isAuthenticated
                      ? 'Account Synced with Serverpod'
                      : 'Guest Preview Mode',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  isAuthenticated
                      ? 'Bookmarks and profile changes persist in PostgreSQL.'
                      : isServerSynced
                      ? 'Sign in to save your profile & bookmarks across sessions.'
                      : 'Sign in once connected to Serverpod to sync your data.',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12.5),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (isAuthenticated)
            TextButton(
              onPressed: onSignOut,
              child: const Text('Sign out'),
            )
          else
            FilledButton(
              onPressed: onSignIn,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.indigo,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
              ),
              child: const Text('Sign in'),
            ),
        ],
      ),
    );
  }
}

class _CompactSavedTile extends StatelessWidget {
  const _CompactSavedTile({
    required this.event,
    required this.onTap,
    required this.onRemove,
  });

  final CampusEvent event;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: event.category.tint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  event.category.icon,
                  color: event.category.accent,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${event.organizingCollege} • ${DateFormatters.compactDate(event.eventDate)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Remove bookmark',
                onPressed: onRemove,
                icon: const Icon(
                  Icons.bookmark_rounded,
                  color: AppColors.indigo,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
