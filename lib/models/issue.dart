import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

enum IssueStatus {
  reported('Reported', AppColors.statusReported),
  inProgress('In progress', AppColors.statusInProgress),
  resolved('Fixed', AppColors.statusResolved);

  const IssueStatus(this.label, this.color);

  final String label;
  final Color color;
}

class Issue {
  Issue({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.location,
    required this.reporterName,
    required this.reportedAt,
    required this.upvotes,
    required this.comments,
    this.imagePath,
    this.isUpvoted = false,
  });

  final String id;
  final String title;
  final String description;
  final IssueStatus status;
  final String location;
  final String reporterName;
  final DateTime reportedAt;

  /// Path to a bundled image under assets/images.
  final String? imagePath;
  final int comments;
  int upvotes;
  bool isUpvoted;

  String get reporterInitials {
    final parts = reporterName.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  String get timeAgo {
    final diff = DateTime.now().difference(reportedAt);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'yesterday';
    if (diff.inDays < 7) return '${diff.inDays} days ago';
    final weeks = diff.inDays ~/ 7;
    return weeks == 1 ? 'a week ago' : '$weeks weeks ago';
  }
}
