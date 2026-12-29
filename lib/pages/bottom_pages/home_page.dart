import 'package:material_ui/material_ui.dart';

import '../../data/dummy_issues.dart';
import '../../models/issue.dart';
import '../../theme/app_colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.userName = 'Rahul'});

  final String userName;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Issue> issues = buildDummyIssues();

  String getGreeting() {
    int hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good morning';
    } else if (hour < 17) {
      return 'Good afternoon';
    } else {
      return 'Good evening';
    }
  }

  int countByStatus(IssueStatus status) {
    int count = 0;
    for (Issue issue in issues) {
      if (issue.status == status) {
        count++;
      }
    }
    return count;
  }

  void toggleUpvote(Issue issue) {
    setState(() {
      if (issue.isUpvoted) {
        issue.isUpvoted = false;
        issue.upvotes--;
      } else {
        issue.isUpvoted = true;
        issue.upvotes++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting
          Text(
            '${getGreeting()}, ${widget.userName}',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.ink,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "Here's what your neighbours are talking about today.",
            style: TextStyle(fontSize: 14, color: AppColors.muted),
          ),
          SizedBox(height: 20),

          // Blue summary card
          buildSummaryCard(),
          SizedBox(height: 20),

          // Section heading
          Row(
            children: [
              Text(
                'Community activity',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.ink,
                ),
              ),
              Spacer(),
              Text(
                '${issues.length} posts',
                style: TextStyle(fontSize: 13, color: AppColors.muted),
              ),
            ],
          ),
          SizedBox(height: 12),

          // List of issues
          if (issues.isEmpty)
            buildEmptyMessage()
          else
            for (Issue issue in issues) buildIssueCard(issue),
        ],
      ),
    );
  }

  // ---------------- Summary card ----------------

  Widget buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: AppColors.summaryGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on_outlined, color: Colors.white70, size: 16),
              SizedBox(width: 4),
              Text(
                'Your tole this week',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
          SizedBox(height: 14),
          Row(
            children: [
              buildStat(countByStatus(IssueStatus.reported), 'New'),
              buildStat(countByStatus(IssueStatus.inProgress), 'Being fixed'),
              buildStat(countByStatus(IssueStatus.resolved), 'Fixed'),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildStat(int value, String label) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$value',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(label, style: TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  // ---------------- Issue card ----------------

  Widget buildIssueCard(Issue issue) {
    return Container(
      margin: EdgeInsets.only(bottom: 14),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Reporter name, location and status
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.line,
                child: Text(
                  issue.reporterInitials,
                  style: TextStyle(
                    color: AppColors.ink,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      issue.reporterName,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      '${issue.location} · ${issue.timeAgo}',
                      style: TextStyle(fontSize: 12, color: AppColors.muted),
                    ),
                  ],
                ),
              ),
              buildStatusLabel(issue.status),
            ],
          ),
          SizedBox(height: 12),

          // Title and description
          Text(
            issue.title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.ink,
            ),
          ),
          SizedBox(height: 6),
          Text(
            issue.description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 14, color: AppColors.body),
          ),

          // Photo (only if the issue has one)
          if (issue.imagePath != null) ...[
            SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                issue.imagePath!,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ],
          SizedBox(height: 8),

          // Like and comment buttons
          Row(
            children: [
              TextButton.icon(
                onPressed: () => toggleUpvote(issue),
                icon: Icon(
                  issue.isUpvoted
                      ? Icons.thumb_up_alt
                      : Icons.thumb_up_alt_outlined,
                  size: 18,
                ),
                label: Text('${issue.upvotes}'),
                style: TextButton.styleFrom(
                  foregroundColor: issue.isUpvoted
                      ? AppColors.primary
                      : AppColors.muted,
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(Icons.chat_bubble_outline, size: 18),
                label: Text('${issue.comments}'),
                style: TextButton.styleFrom(foregroundColor: AppColors.muted),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildStatusLabel(IssueStatus status) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: status.color),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: status.color,
        ),
      ),
    );
  }

  // ---------------- Empty message ----------------

  Widget buildEmptyMessage() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 40),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.forum_outlined, size: 48, color: AppColors.muted),
            SizedBox(height: 12),
            Text(
              'No issues here right now',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Spotted something? Tap Report and let your ward know.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}
