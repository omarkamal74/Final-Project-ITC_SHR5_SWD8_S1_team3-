import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:final_project/models/proposal_model.dart';
import 'package:final_project/models/request_helpers.dart';
import 'package:final_project/services/requests_service.dart';
import 'package:final_project/widgets/common_widgets.dart';

class ClientChatProposalCard extends StatefulWidget {
  final String requestId;

  const ClientChatProposalCard({super.key, required this.requestId});

  @override
  State<ClientChatProposalCard> createState() => _ClientChatProposalCardState();
}

class _ClientChatProposalCardState extends State<ClientChatProposalCard> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('حصلت مشكلة: $e')));
      }
    }
    if (mounted) setState(() => _busy = false);
  }

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Row(
      children: [
        Text(label, style: TextStyle(fontSize: 13, color: kMuted)),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: kInk,
          ),
        ),
      ],
    ),
  );

  Widget _details(ProposalData p) {
    final parts = formatVisit(p.visitDate, p.visitTime).split(' · ');
    return Column(
      children: [
        _row('السعر المقترح', p.priceLabel),
        _row('مدة الخدمة', p.hoursLabel),
        _row('يوم الزيارة', parts.first),
        _row('ساعة الزيارة', parts.length > 1 ? parts.last : ''),
      ],
    );
  }

  Widget _box({
    required Color border,
    required Color bg,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('Requests')
          .doc(widget.requestId)
          .snapshots(),
      builder: (context, snap) {
        final d = snap.data?.data();
        if (d == null) return const SizedBox.shrink();

        final status = (d['status'] ?? '').toString();
        final p = ProposalData.fromMap(d['proposal']);

        if (status == 'proposed' && p != null) {
          return _box(
            border: kTeal,
            bg: Colors.white,
            children: [
              Text(
                'اقتراح اتفاق من الفني',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: kInk,
                ),
              ),
              const SizedBox(height: 4),
              _details(p),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 46,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kTeal,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _busy
                            ? null
                            : () => _run(
                                () => RequestsService.acceptProposal(
                                  widget.requestId,
                                ),
                              ),
                        child: const Text(
                          'تأكيد الاتفاق',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: kLine),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _busy
                            ? null
                            : () => _run(
                                () => RequestsService.rejectProposal(
                                  widget.requestId,
                                ),
                              ),
                        child: const Text(
                          'رفض',
                          style: TextStyle(color: Color(0xffC0392B)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        }

        if (status == 'on_the_way' || status == 'agreed') {
          return _box(
            border: const Color(0xff1E9E6A),
            bg: const Color(0xffE8F6F0),
            children: [
              const Text(
                'تم الاتفاق · الفني في الطريق',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1E9E6A),
                ),
              ),
              if (p != null) ...[const SizedBox(height: 4), _details(p)],
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kTeal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _busy
                      ? null
                      : () => _run(
                          () => RequestsService.confirmCompletion(
                            widget.requestId,
                          ),
                        ),
                  child: const Text(
                    'تأكيد إتمام الخدمة',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          );
        }

        if (status == 'tech_done') {
          return _box(
            border: const Color(0xffD9822B),
            bg: const Color(0xffFDF3E6),
            children: [
              const Text(
                'الفني بيقول إنه خلّص الخدمة',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xffD9822B),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'لو استلمت الخدمة أكّد إتمامها.',
                style: TextStyle(fontSize: 12, color: kMuted),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kTeal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _busy
                      ? null
                      : () => _run(
                          () => RequestsService.confirmCompletion(
                            widget.requestId,
                          ),
                        ),
                  child: const Text(
                    'تأكيد إتمام الخدمة',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          );
        }

        if (status == 'completed' || status == 'rated') {
          return _box(
            border: const Color(0xff1E9E6A),
            bg: const Color(0xffE8F6F0),
            children: const [
              Text(
                'تمت الخدمة بنجاح',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1E9E6A),
                ),
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
