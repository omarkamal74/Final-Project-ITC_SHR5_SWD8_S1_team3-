import 'package:final_project/widgets/common_widgets.dart';
import 'package:final_project/models/request_helpers.dart';
import 'package:final_project/models/servicerequest_model.dart';
import 'package:flutter/material.dart';

class RequestCard extends StatelessWidget {
  final ServiceRequestModel request;
  final VoidCallback onTap;

  const RequestCard({super.key, required this.request, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final info = statusInfo(request.status);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: kLine),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'طلب #${request.requestNumber}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kInk,
                  ),
                ),
                Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: info.bg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    info.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: info.color,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              request.problemDescription,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14, color: kInk),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Text(
                  formatSent(request.createdAt.toDate()),
                  style: TextStyle(fontSize: 12, color: kMuted),
                ),
                Spacer(),
                Text(
                  'التفاصيل',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: kTeal,
                  ),
                ),
                Icon(Icons.chevron_left, size: 18, color: kTeal),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
