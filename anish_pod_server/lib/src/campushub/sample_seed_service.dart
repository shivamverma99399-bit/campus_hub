import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'postgres_timestamp_encoder.dart';

/// Seeds clearly labelled sample categories and events when tables are empty.
class SampleSeedService {
  SampleSeedService._();

  static Future<void> ensureSeeded(Session session) async {
    PostgresTimestampCompatEncoder.ensureInstalled();
    final existingCategories = await EventCategoryItem.db.count(session);
    if (existingCategories == 0) {
      await EventCategoryItem.db.insert(session, _defaultCategories());
    }

    final existingEvents = await CampusEventRecord.db.count(session);
    if (existingEvents == 0) {
      await CampusEventRecord.db.insert(session, _defaultSampleEvents());
    }
  }

  static List<EventCategoryItem> _defaultCategories() => [
    EventCategoryItem(
      slug: 'hackathons',
      name: 'Hackathons',
      description: '24–48 hour product building and innovation sprints',
      sortOrder: 1,
    ),
    EventCategoryItem(
      slug: 'college-fests',
      name: 'College Fests',
      description: 'Inter-college cultural and technical flagship festivals',
      sortOrder: 2,
    ),
    EventCategoryItem(
      slug: 'coding-competitions',
      name: 'Coding Competitions',
      description: 'Timed algorithmic and competitive programming contests',
      sortOrder: 3,
    ),
    EventCategoryItem(
      slug: 'workshops',
      name: 'Workshops',
      description: 'Hands-on engineering, AI, and design bootcamps',
      sortOrder: 4,
    ),
    EventCategoryItem(
      slug: 'technical-events',
      name: 'Technical Events',
      description: 'Robotics trials, hardware demos, and system challenges',
      sortOrder: 5,
    ),
    EventCategoryItem(
      slug: 'cultural-events',
      name: 'Cultural Events',
      description: 'Music, theatre, dance, and student media showcases',
      sortOrder: 6,
    ),
    EventCategoryItem(
      slug: 'sports-events',
      name: 'Sports Events',
      description: 'Inter-university tournaments and campus leagues',
      sortOrder: 7,
    ),
    EventCategoryItem(
      slug: 'seminars',
      name: 'Seminars',
      description: 'Guest engineering talks, panels, and research colloquia',
      sortOrder: 8,
    ),
  ];

  static List<CampusEventRecord> _defaultSampleEvents() {
    final now = DateTime.now().toUtc();
    final baseDay = DateTime.utc(now.year, now.month, now.day);

    return [
      CampusEventRecord(
        title: 'BuildSprint 48H: Campus AI Hackathon',
        organizingCollege: 'IIT Bombay Tech Cell',
        city: 'Mumbai',
        categorySlug: 'hackathons',
        eventDate: baseDay.add(const Duration(days: 12)),
        registrationDeadline: baseDay.add(const Duration(days: 7)),
        mode: 'Offline',
        venue: 'Convocation Hall, Powai Campus',
        shortTagline: '48-hour product engineering sprint for student builders',
        description:
            'BuildSprint 48H brings together student engineers, designers, and '
            'product thinkers for an intense weekend of rapid prototyping. Teams '
            'pick tracks across Campus Productivity, Developer Tools, and Civic Tech, '
            'receive live architecture mentorship, and pitch working demos to '
            'startup founders and engineering leads.',
        eligibility:
            'Open to all undergraduate & postgraduate students (teams of 2–4). '
            'Valid college ID required at check-in.',
        prizeInfo:
            '₹2,50,000 total prize pool + cloud credits + fast-track internship interviews',
        schedule: [
          EventScheduleEntry(
            timeLabel: 'Day 1 • 09:30 AM',
            title: 'Check-in & Problem Statement Reveal',
            detail: 'Team verification, track briefing, and mentor pairing.',
          ),
          EventScheduleEntry(
            timeLabel: 'Day 1 • 02:00 PM',
            title: 'Architecture Review Checkpoint',
            detail:
                '15-minute technical feedback session with industry mentors.',
          ),
          EventScheduleEntry(
            timeLabel: 'Day 2 • 04:00 PM',
            title: 'Final Demo & Jury Pitch',
            detail: '4-minute live product demo followed by 2-minute Q&A.',
          ),
        ],
        registrationUrl: 'https://campushub.example.edu/sample/buildsprint-48h',
        bannerSeed: 101,
        isFeatured: true,
        isTrending: true,
        isSampleData: true,
      ),
      CampusEventRecord(
        title: 'HackOrbit National FinTech Challenge',
        organizingCollege: 'BITS Pilani Innovation Lab',
        city: 'Remote / Online',
        categorySlug: 'hackathons',
        eventDate: baseDay.add(const Duration(days: 18)),
        registrationDeadline: baseDay.add(const Duration(days: 10)),
        mode: 'Online',
        venue: 'Discord + Live Jury Stream',
        shortTagline: 'Build accessible financial tools for first-time earners',
        description:
            'A nationwide virtual hackathon focused on transparent personal finance, '
            'micro-savings, and student credit literacy. Submit your GitHub repo, '
            'architecture note, and a 3-minute walkthrough video before finals.',
        eligibility:
            'Open to college students across India (solo or teams up to 3).',
        prizeInfo: '₹1,75,000 cash prizes + ₹75,000 special UI/UX craft award',
        schedule: [
          EventScheduleEntry(
            timeLabel: 'Week 1 • Fri 6:00 PM',
            title: 'Kickoff & API Sandbox Briefing',
            detail: 'Walkthrough of mock payment & ledger datasets.',
          ),
          EventScheduleEntry(
            timeLabel: 'Week 1 • Sun 8:00 PM',
            title: 'Prototype Submission Cutoff',
            detail: 'Repository freeze and demo video upload deadline.',
          ),
          EventScheduleEntry(
            timeLabel: 'Week 2 • Wed 5:00 PM',
            title: 'Top 10 Live Finals',
            detail: 'Remote jury presentations and winner announcement.',
          ),
        ],
        registrationUrl:
            'https://campushub.example.edu/sample/hackorbit-fintech',
        bannerSeed: 202,
        isFeatured: true,
        isTrending: true,
        isSampleData: true,
      ),
      CampusEventRecord(
        title: 'Confluence 2026 Annual Tech & Cultural Fest',
        organizingCollege: 'NIT Trichy Student Council',
        city: 'Tiruchirappalli',
        categorySlug: 'college-fests',
        eventDate: baseDay.add(const Duration(days: 24)),
        registrationDeadline: baseDay.add(const Duration(days: 16)),
        mode: 'Offline',
        venue: 'Main Auditorium & Central Lawns',
        shortTagline:
            'Three days of robotics, stage shows, and campus showcases',
        description:
            'Confluence is a flagship inter-college festival combining flagship '
            'technical challenges, keynote fireside chats, indie music nights, and '
            'student club exhibitions across 30+ campus venues.',
        eligibility:
            'Open to students from all recognized universities and colleges.',
        prizeInfo: '₹4,00,000 cumulative festival prize pool across 18 events',
        schedule: [
          EventScheduleEntry(
            timeLabel: 'Day 1 • 10:00 AM',
            title: 'Opening Keynote & Club Expo',
            detail: 'Campus innovation booths and hardware showcases.',
          ),
          EventScheduleEntry(
            timeLabel: 'Day 2 • 01:30 PM',
            title: 'Inter-College Flagship Rounds',
            detail: 'Quizzes, robotics, designathon, and case competitions.',
          ),
          EventScheduleEntry(
            timeLabel: 'Day 3 • 07:00 PM',
            title: 'Pro-Night & Closing Awards',
            detail: 'Championship trophy ceremony and live band showcase.',
          ),
        ],
        registrationUrl: 'https://campushub.example.edu/sample/confluence-fest',
        bannerSeed: 303,
        isFeatured: true,
        isTrending: false,
        isSampleData: true,
      ),
      CampusEventRecord(
        title: 'CodePulse ICPC-Style Algorithm Open',
        organizingCollege: 'IIIT Hyderabad Programming Club',
        city: 'Remote / Online',
        categorySlug: 'coding-competitions',
        eventDate: baseDay.add(const Duration(days: 5)),
        registrationDeadline: baseDay.add(const Duration(days: 3)),
        mode: 'Online',
        venue: 'Online Judge Arena',
        shortTagline:
            '3-hour algorithmic contest with live editorial walkthroughs',
        description:
            'Sharpen your data structures and graph theory skills in a timed '
            '6-problem contest calibrated from Div-2 warmups to regional-level '
            'optimization challenges, followed by live problem-setter editorials.',
        eligibility:
            'Individual participation; open to any currently enrolled college student.',
        prizeInfo: '₹60,000 cash rewards + top-25 merit certificates',
        schedule: [
          EventScheduleEntry(
            timeLabel: '6:45 PM',
            title: 'Environment Check & Rules',
            detail: 'Judge lobby opens 15 minutes before contest start.',
          ),
          EventScheduleEntry(
            timeLabel: '7:00 PM – 10:00 PM',
            title: 'Rated Contest Window',
            detail: '6 algorithmic problems with ICPC penalty scoring.',
          ),
          EventScheduleEntry(
            timeLabel: '10:15 PM',
            title: 'Live Editorial Stream',
            detail: 'Step-by-step complexity analysis by problem setters.',
          ),
        ],
        registrationUrl: 'https://campushub.example.edu/sample/codepulse-open',
        bannerSeed: 404,
        isFeatured: false,
        isTrending: true,
        isSampleData: true,
      ),
      CampusEventRecord(
        title: 'Full-Stack Dart & Serverpod Systems Workshop',
        organizingCollege: 'COEP Technological University ACM',
        city: 'Pune',
        categorySlug: 'workshops',
        eventDate: baseDay.add(const Duration(days: 9)),
        registrationDeadline: baseDay.add(const Duration(days: 6)),
        mode: 'Offline',
        venue: 'Academic Complex Lab 302',
        shortTagline:
            'Hands-on session building type-safe Flutter + Postgres apps',
        description:
            'Go from schema modeling to live Flutter UI in one Saturday. '
            'Participants build a real multi-screen mobile backend with typed RPC '
            'endpoints, database migrations, and clean state management.',
        eligibility:
            'Beginner-friendly; basic familiarity with any OOP language recommended.',
        prizeInfo: 'Completion badge + starter project templates + lab swags',
        schedule: [
          EventScheduleEntry(
            timeLabel: '10:00 AM',
            title: 'Relational Models & Code Generation',
            detail: 'Designing clean tables and generated client bindings.',
          ),
          EventScheduleEntry(
            timeLabel: '12:30 PM',
            title: 'Endpoints, Queries & Validation',
            detail: 'Writing testable backend services with PostgreSQL.',
          ),
          EventScheduleEntry(
            timeLabel: '03:00 PM',
            title: 'Connecting Flutter UI',
            detail: 'Wiring live search, filters, and optimistic bookmarks.',
          ),
        ],
        registrationUrl: 'https://campushub.example.edu/sample/dart-workshop',
        bannerSeed: 505,
        isFeatured: false,
        isTrending: false,
        isSampleData: true,
      ),
      CampusEventRecord(
        title: 'Zero-to-One Robotics & Embedded Systems Expo',
        organizingCollege: 'DTU Mechatronics Society',
        city: 'New Delhi',
        categorySlug: 'technical-events',
        eventDate: baseDay.add(const Duration(days: 15)),
        registrationDeadline: baseDay.add(const Duration(days: 11)),
        mode: 'Offline',
        venue: 'SPS Block & Robotics Arena',
        shortTagline: 'Autonomous rover trials, PCB teardown & hardware demos',
        description:
            'Showcase autonomous bots, custom sensor arrays, and low-power edge '
            'controllers. Includes a line-follower sprint, obstacle course, and '
            'hardware design critique with embedded engineering mentors.',
        eligibility:
            'Teams of 2–5 students from engineering & polytechnic colleges.',
        prizeInfo: '₹1,10,000 in hardware grants and cash awards',
        schedule: [
          EventScheduleEntry(
            timeLabel: '09:00 AM',
            title: 'Bot Inspection & Arena Calibration',
            detail: 'Weight, dimension, and battery safety verification.',
          ),
          EventScheduleEntry(
            timeLabel: '11:30 AM',
            title: 'Qualifier Heats',
            detail: 'Timed autonomous navigation runs across two tracks.',
          ),
          EventScheduleEntry(
            timeLabel: '04:00 PM',
            title: 'Finals & Jury Showcase',
            detail: 'Head-to-head finals and engineering design awards.',
          ),
        ],
        registrationUrl: 'https://campushub.example.edu/sample/robotics-expo',
        bannerSeed: 606,
        isFeatured: false,
        isTrending: false,
        isSampleData: true,
      ),
      CampusEventRecord(
        title: 'Prism Unplugged: Inter-College Indie & Theatre Night',
        organizingCollege: 'St. Xavier’s Cultural Committee',
        city: 'Mumbai',
        categorySlug: 'cultural-events',
        eventDate: baseDay.add(const Duration(days: 20)),
        registrationDeadline: baseDay.add(const Duration(days: 13)),
        mode: 'Offline',
        venue: 'College Quadrangle Amphitheatre',
        shortTagline: 'Acoustic bands, street plays, and short-film screenings',
        description:
            'An evening celebrating student performing arts—featuring original '
            'acoustic compositions, contemporary theatre ensembles, and a curated '
            '60-minute student short-film showcase.',
        eligibility:
            'Open to all university students; audition clip required for bands.',
        prizeInfo: '₹75,000 total awards + studio recording vouchers',
        schedule: [
          EventScheduleEntry(
            timeLabel: '04:30 PM',
            title: 'Student Short-Film Showcase',
            detail: 'Screening of 5 shortlisted campus documentaries.',
          ),
          EventScheduleEntry(
            timeLabel: '06:00 PM',
            title: 'Street Theatre Finals',
            detail: '12-minute stage performances by finalist troupes.',
          ),
          EventScheduleEntry(
            timeLabel: '07:45 PM',
            title: 'Acoustic Band Showcase',
            detail: 'Live unplugged performances under the quadrangle lights.',
          ),
        ],
        registrationUrl: 'https://campushub.example.edu/sample/prism-unplugged',
        bannerSeed: 707,
        isFeatured: false,
        isTrending: false,
        isSampleData: true,
      ),
      CampusEventRecord(
        title: 'Summit Cup 5v5 Inter-University Futsal Open',
        organizingCollege: 'Anna University Sports Board',
        city: 'Chennai',
        categorySlug: 'sports-events',
        eventDate: baseDay.add(const Duration(days: 28)),
        registrationDeadline: baseDay.add(const Duration(days: 19)),
        mode: 'Offline',
        venue: 'University Floodlit Turf Courts',
        shortTagline: 'Knockout 5v5 futsal championship for college squads',
        description:
            'Fast-paced floodlit 5v5 futsal tournament bringing 24 college squads '
            'together across group stages and weekend knockouts with certified '
            'referees and live match stats.',
        eligibility:
            'College squads of 5 starters + 3 substitutes; bonafide certificate required.',
        prizeInfo:
            '₹90,000 championship purse + Golden Boot & Best Keeper trophies',
        schedule: [
          EventScheduleEntry(
            timeLabel: 'Day 1 • 08:00 AM',
            title: 'Group Stage Fixtures',
            detail: 'Round-robin 20-minute matches across 4 groups.',
          ),
          EventScheduleEntry(
            timeLabel: 'Day 2 • 03:00 PM',
            title: 'Quarterfinals & Semifinals',
            detail: 'Knockout stage under floodlights.',
          ),
          EventScheduleEntry(
            timeLabel: 'Day 2 • 07:30 PM',
            title: 'Grand Final & Presentation',
            detail: 'Championship match and player awards.',
          ),
        ],
        registrationUrl: 'https://campushub.example.edu/sample/summit-futsal',
        bannerSeed: 808,
        isFeatured: false,
        isTrending: false,
        isSampleData: true,
      ),
      CampusEventRecord(
        title: 'Designing High-Scale Distributed Systems Seminar',
        organizingCollege: 'IISc Bangalore Systems Forum',
        city: 'Remote / Online',
        categorySlug: 'seminars',
        eventDate: baseDay.add(const Duration(days: 4)),
        registrationDeadline: baseDay.add(const Duration(days: 3)),
        mode: 'Online',
        venue: 'Live Interactive Webinar',
        shortTagline:
            'Engineering deep-dive on consensus, queues & latency budgets',
        description:
            'Principal engineers break down real-world postmortems, read/write '
            'amplification trade-offs, and how student engineers can build strong '
            'systems intuition through small reproducible benchmarks.',
        eligibility: 'Open to all students & early-career developers.',
        prizeInfo: 'Verified attendance certificate + curated reading list',
        schedule: [
          EventScheduleEntry(
            timeLabel: '05:00 PM',
            title: 'Keynote: Anatomy of Tail Latency',
            detail: '45-minute architecture talk with live diagrams.',
          ),
          EventScheduleEntry(
            timeLabel: '05:45 PM',
            title: 'Live Q&A & Career Panel',
            detail: 'Interactive questions on systems projects & internships.',
          ),
        ],
        registrationUrl: 'https://campushub.example.edu/sample/systems-seminar',
        bannerSeed: 909,
        isFeatured: false,
        isTrending: false,
        isSampleData: true,
      ),
      CampusEventRecord(
        title: 'ClimateTech Campus Ideathon & Hackathon',
        organizingCollege: 'IIT Madras Sustainability Hub',
        city: 'Remote / Online',
        categorySlug: 'hackathons',
        eventDate: baseDay.add(const Duration(days: 14)),
        registrationDeadline: baseDay.add(const Duration(days: 9)),
        mode: 'Online',
        venue: 'Online Pitch Rooms',
        shortTagline:
            'Software & data solutions for campus energy and water efficiency',
        description:
            'Design practical dashboards, predictive sensors, or campus waste '
            'routing prototypes using open telemetry datasets. Mentors from clean '
            'energy startups guide shortlisted teams.',
        eligibility: 'Teams of 2–4 undergraduate or master’s students.',
        prizeInfo: '₹1,20,000 grants + incubator office hours',
        schedule: [
          EventScheduleEntry(
            timeLabel: 'Day 1 • 11:00 AM',
            title: 'Dataset Release & Track Q&A',
            detail: 'Overview of campus smart-meter telemetry schemas.',
          ),
          EventScheduleEntry(
            timeLabel: 'Day 2 • 05:00 PM',
            title: 'Final Demo Submission',
            detail: 'Live pitch decks and working prototype links.',
          ),
        ],
        registrationUrl:
            'https://campushub.example.edu/sample/climatetech-hack',
        bannerSeed: 1010,
        isFeatured: false,
        isTrending: true,
        isSampleData: true,
      ),
    ];
  }
}
