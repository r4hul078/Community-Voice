import '../models/issue.dart';

/// Placeholder data until the backend is wired up.
List<Issue> buildDummyIssues() {
  final now = DateTime.now();
  return [
    Issue(
      id: '1',
      title: 'Pothole on Main Road',
      description:
          'Big pothole right outside the Baneshwor chowk bus stop. Two bikes '
          'slipped here this week after the rain. The ward team has started patching.',
      status: IssueStatus.inProgress,
      location: 'Baneshwor, Ward 10',
      reporterName: 'Sita Gurung',
      reportedAt: now.subtract(const Duration(days: 1, hours: 2)),
      imagePath: 'assets/images/pothole-road.jpg',
      upvotes: 42,
      comments: 3,
    ),
  ];
}
