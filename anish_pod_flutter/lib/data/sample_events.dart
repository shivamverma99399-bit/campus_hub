import '../models/campus_event.dart';

/// Clearly labelled sample events for MVP UI testing and initial seeding.
///
/// These are fictional/sample college opportunities and are explicitly
/// surfaced with a "Sample" indicator in the UI.
class SampleEventsData {
  SampleEventsData._();

  static const StudentProfile defaultStudentProfile = StudentProfile(
    fullName: 'Aarav Mehta',
    collegeName: 'National Institute of Technology, Pune (Sample)',
    degreeAndYear: 'B.Tech CSE • 3rd Year',
    city: 'Pune',
    email: 'aarav.mehta@campus-demo.edu',
    interests: [
      EventCategory.hackathons,
      EventCategory.codingCompetitions,
      EventCategory.workshops,
    ],
  );

  static List<CampusEvent> buildSampleEvents({DateTime? referenceDate}) {
    final base = referenceDate ?? DateTime.now();
    final today = DateTime(base.year, base.month, base.day);

    return [
      CampusEvent(
        id: 1,
        title: 'BuildSprint 48H: Campus AI Hackathon',
        organizingCollege: 'IIT Bombay Tech Cell',
        city: 'Mumbai',
        category: EventCategory.hackathons,
        eventDate: today.add(const Duration(days: 12)),
        registrationDeadline: today.add(const Duration(days: 7)),
        mode: EventMode.offline,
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
        schedule: const [
          EventScheduleItem(
            timeLabel: 'Day 1 • 09:30 AM',
            title: 'Check-in & Problem Statement Reveal',
            detail: 'Team verification, track briefing, and mentor pairing.',
          ),
          EventScheduleItem(
            timeLabel: 'Day 1 • 02:00 PM',
            title: 'Architecture Review Checkpoint',
            detail:
                '15-minute technical feedback session with industry mentors.',
          ),
          EventScheduleItem(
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
      CampusEvent(
        id: 2,
        title: 'HackOrbit National FinTech Challenge',
        organizingCollege: 'BITS Pilani Innovation Lab',
        city: 'Remote / Online',
        category: EventCategory.hackathons,
        eventDate: today.add(const Duration(days: 18)),
        registrationDeadline: today.add(const Duration(days: 10)),
        mode: EventMode.online,
        venue: 'Discord + Live Jury Stream',
        shortTagline: 'Build accessible financial tools for first-time earners',
        description:
            'A nationwide virtual hackathon focused on transparent personal finance, '
            'micro-savings, and student credit literacy. Submit your GitHub repo, '
            'architecture note, and a 3-minute walkthrough video before finals.',
        eligibility:
            'Open to college students across India (solo or teams up to 3).',
        prizeInfo: '₹1,75,000 cash prizes + ₹75,000 special UI/UX craft award',
        schedule: const [
          EventScheduleItem(
            timeLabel: 'Week 1 • Fri 6:00 PM',
            title: 'Kickoff & API Sandbox Briefing',
            detail: 'Walkthrough of mock payment & ledger datasets.',
          ),
          EventScheduleItem(
            timeLabel: 'Week 1 • Sun 8:00 PM',
            title: 'Prototype Submission Cutoff',
            detail: 'Repository freeze and demo video upload deadline.',
          ),
          EventScheduleItem(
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
      CampusEvent(
        id: 3,
        title: 'Confluence 2026 Annual Tech & Cultural Fest',
        organizingCollege: 'NIT Trichy Student Council',
        city: 'Tiruchirappalli',
        category: EventCategory.collegeFests,
        eventDate: today.add(const Duration(days: 24)),
        registrationDeadline: today.add(const Duration(days: 16)),
        mode: EventMode.offline,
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
        schedule: const [
          EventScheduleItem(
            timeLabel: 'Day 1 • 10:00 AM',
            title: 'Opening Keynote & Club Expo',
            detail: 'Campus innovation booths and hardware showcases.',
          ),
          EventScheduleItem(
            timeLabel: 'Day 2 • 01:30 PM',
            title: 'Inter-College Flagship Rounds',
            detail: 'Quizzes, robotics, designathon, and case competitions.',
          ),
          EventScheduleItem(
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
      CampusEvent(
        id: 4,
        title: 'CodePulse ICPC-Style Algorithm Open',
        organizingCollege: 'IIIT Hyderabad Programming Club',
        city: 'Remote / Online',
        category: EventCategory.codingCompetitions,
        eventDate: today.add(const Duration(days: 5)),
        registrationDeadline: today.add(const Duration(days: 3)),
        mode: EventMode.online,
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
        schedule: const [
          EventScheduleItem(
            timeLabel: '6:45 PM',
            title: 'Environment Check & Rules',
            detail: 'Judge lobby opens 15 minutes before contest start.',
          ),
          EventScheduleItem(
            timeLabel: '7:00 PM – 10:00 PM',
            title: 'Rated Contest Window',
            detail: '6 algorithmic problems with ICPC penalty scoring.',
          ),
          EventScheduleItem(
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
      CampusEvent(
        id: 5,
        title: 'Full-Stack Dart & Serverpod Systems Workshop',
        organizingCollege: 'COEP Technological University ACM',
        city: 'Pune',
        category: EventCategory.workshops,
        eventDate: today.add(const Duration(days: 9)),
        registrationDeadline: today.add(const Duration(days: 6)),
        mode: EventMode.offline,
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
        schedule: const [
          EventScheduleItem(
            timeLabel: '10:00 AM',
            title: 'Relational Models & Code Generation',
            detail: 'Designing clean tables and generated client bindings.',
          ),
          EventScheduleItem(
            timeLabel: '12:30 PM',
            title: 'Endpoints, Queries & Validation',
            detail: 'Writing testable backend services with PostgreSQL.',
          ),
          EventScheduleItem(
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
      CampusEvent(
        id: 6,
        title: 'Zero-to-One Robotics & Embedded Systems Expo',
        organizingCollege: 'DTU Mechatronics Society',
        city: 'New Delhi',
        category: EventCategory.technicalEvents,
        eventDate: today.add(const Duration(days: 15)),
        registrationDeadline: today.add(const Duration(days: 11)),
        mode: EventMode.offline,
        venue: 'SPS Block & Robotics Arena',
        shortTagline: 'Autonomous rover trials, PCB teardown & hardware demos',
        description:
            'Showcase autonomous bots, custom sensor arrays, and low-power edge '
            'controllers. Includes a line-follower sprint, obstacle course, and '
            'hardware design critique with embedded engineering mentors.',
        eligibility:
            'Teams of 2–5 students from engineering & polytechnic colleges.',
        prizeInfo: '₹1,10,000 in hardware grants and cash awards',
        schedule: const [
          EventScheduleItem(
            timeLabel: '09:00 AM',
            title: 'Bot Inspection & Arena Calibration',
            detail: 'Weight, dimension, and battery safety verification.',
          ),
          EventScheduleItem(
            timeLabel: '11:30 AM',
            title: 'Qualifier Heats',
            detail: 'Timed autonomous navigation runs across two tracks.',
          ),
          EventScheduleItem(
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
      CampusEvent(
        id: 7,
        title: 'Prism Unplugged: Inter-College Indie & Theatre Night',
        organizingCollege: 'St. Xavier’s Cultural Committee',
        city: 'Mumbai',
        category: EventCategory.culturalEvents,
        eventDate: today.add(const Duration(days: 20)),
        registrationDeadline: today.add(const Duration(days: 13)),
        mode: EventMode.offline,
        venue: 'College Quadrangle Amphitheatre',
        shortTagline: 'Acoustic bands, street plays, and short-film screenings',
        description:
            'An evening celebrating student performing arts—featuring original '
            'acoustic compositions, contemporary theatre ensembles, and a curated '
            '60-minute student short-film showcase.',
        eligibility:
            'Open to all university students; audition clip required for bands.',
        prizeInfo: '₹75,000 total awards + studio recording vouchers',
        schedule: const [
          EventScheduleItem(
            timeLabel: '04:30 PM',
            title: 'Student Short-Film Showcase',
            detail: 'Screening of 5 shortlisted campus documentaries.',
          ),
          EventScheduleItem(
            timeLabel: '06:00 PM',
            title: 'Street Theatre Finals',
            detail: '12-minute stage performances by finalist troupes.',
          ),
          EventScheduleItem(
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
      CampusEvent(
        id: 8,
        title: 'Summit Cup 5v5 Inter-University Futsal Open',
        organizingCollege: 'Anna University Sports Board',
        city: 'Chennai',
        category: EventCategory.sportsEvents,
        eventDate: today.add(const Duration(days: 28)),
        registrationDeadline: today.add(const Duration(days: 19)),
        mode: EventMode.offline,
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
        schedule: const [
          EventScheduleItem(
            timeLabel: 'Day 1 • 08:00 AM',
            title: 'Group Stage Fixtures',
            detail: 'Round-robin 20-minute matches across 4 groups.',
          ),
          EventScheduleItem(
            timeLabel: 'Day 2 • 03:00 PM',
            title: 'Quarterfinals & Semifinals',
            detail: 'Knockout stage under floodlights.',
          ),
          EventScheduleItem(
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
      CampusEvent(
        id: 9,
        title: 'Designing High-Scale Distributed Systems Seminar',
        organizingCollege: 'IISc Bangalore Systems Forum',
        city: 'Remote / Online',
        category: EventCategory.seminars,
        eventDate: today.add(const Duration(days: 4)),
        registrationDeadline: today.add(const Duration(days: 3)),
        mode: EventMode.online,
        venue: 'Live Interactive Webinar',
        shortTagline:
            'Engineering deep-dive on consensus, queues & latency budgets',
        description:
            'Principal engineers break down real-world postmortems, read/write '
            'amplification trade-offs, and how student engineers can build strong '
            'systems intuition through small reproducible benchmarks.',
        eligibility: 'Open to all students & early-career developers.',
        prizeInfo: 'Verified attendance certificate + curated reading list',
        schedule: const [
          EventScheduleItem(
            timeLabel: '05:00 PM',
            title: 'Keynote: Anatomy of Tail Latency',
            detail: '45-minute architecture talk with live diagrams.',
          ),
          EventScheduleItem(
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
      CampusEvent(
        id: 10,
        title: 'ClimateTech Campus Ideathon & Hackathon',
        organizingCollege: 'IIT Madras Sustainability Hub',
        city: 'Remote / Online',
        category: EventCategory.hackathons,
        eventDate: today.add(const Duration(days: 14)),
        registrationDeadline: today.add(const Duration(days: 9)),
        mode: EventMode.online,
        venue: 'Online Pitch Rooms',
        shortTagline:
            'Software & data solutions for campus energy and water efficiency',
        description:
            'Design practical dashboards, predictive sensors, or campus waste '
            'routing prototypes using open telemetry datasets. Mentors from clean '
            'energy startups guide shortlisted teams.',
        eligibility: 'Teams of 2–4 undergraduate or master’s students.',
        prizeInfo: '₹1,20,000 grants + incubator office hours',
        schedule: const [
          EventScheduleItem(
            timeLabel: 'Day 1 • 11:00 AM',
            title: 'Dataset Release & Track Q&A',
            detail: 'Overview of campus smart-meter telemetry schemas.',
          ),
          EventScheduleItem(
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
