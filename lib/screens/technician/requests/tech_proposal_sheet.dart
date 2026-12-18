import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:final_project/models/proposal_model.dart';
import 'package:final_project/models/request_helpers.dart';
import 'package:final_project/services/requests_service.dart';
import 'package:final_project/screens/technician/shared/tech_widgets.dart';
import 'package:final_project/theme/app_colors.dart';

Future<bool> showTechProposalSheet(
  BuildContext context,
  int requestNumber,
  String requestId,
) async {
  final sent = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) =>
        _ProposalSheet(requestNumber: requestNumber, requestId: requestId),
  );
  return sent ?? false;
}

class _ProposalSheet extends StatefulWidget {
  final int requestNumber;
  final String requestId;

  const _ProposalSheet({required this.requestNumber, required this.requestId});

  @override
  State<_ProposalSheet> createState() => _ProposalSheetState();
}

class _ProposalSheetState extends State<_ProposalSheet> {
  final _price = TextEditingController();
  final _hours = TextEditingController();
  DateTime? _date;
  TimeOfDay? _time;
  bool _busy = false;

  @override
  void dispose() {
    _price.dispose();
    _hours.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (d != null) setState(() => _date = d);
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(
      context: context,
      initialTime: _time ?? const TimeOfDay(hour: 15, minute: 0),
    );
    if (t != null) setState(() => _time = t);
  }

  Future<void> _send() async {
    final price = num.tryParse(_price.text.trim());
    final hours = num.tryParse(_hours.text.trim());
    if (price == null || price <= 0) {
      techSnack(context, 'اكتب السعر صح');
      return;
    }
    if (hours == null || hours <= 0) {
      techSnack(context, 'اكتب المدة المتوقعة بالساعات');
      return;
    }
    if (_date == null || _time == null) {
      techSnack(context, 'اختار يوم الزيارة وساعتها');
      return;
    }
    setState(() => _busy = true);
    try {
      await RequestsService.sendProposal(
        widget.requestId,
        ProposalData(
          price: price,
          hours: hours,
          visitDate: _date!,
          visitTime: _time!,
        ),
      );
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      debugPrint('sendProposal failed: $e');
      if (!mounted) return;
      setState(() => _busy = false);
      techSnack(context, 'الاقتراح ما اتبعتش: $e');
    }
  }

  Widget _pickerTile(
    String label,
    String? value,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.inputBg,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  value ?? label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: value == null ? AppColors.textSoft : AppColors.text,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateText = _date == null
        ? null
        : formatVisit(
            _date!,
            const TimeOfDay(hour: 0, minute: 0),
          ).split(' · ').first;
    final timeText = _time?.format(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ابعت اقتراح للعميل',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'طلب #${widget.requestNumber}',
              style: TextStyle(color: AppColors.textSoft, fontSize: 13),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TechField(
                    label: 'السعر (ج)',
                    hint: '180',
                    controller: _price,
                    keyboard: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TechField(
                    label: 'المدة (ساعات)',
                    hint: '2',
                    controller: _hours,
                    keyboard: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'الميعاد',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _pickerTile(
                  'يوم الزيارة',
                  dateText,
                  Icons.calendar_today_outlined,
                  _pickDate,
                ),
                const SizedBox(width: 12),
                _pickerTile(
                  'ساعة الزيارة',
                  timeText,
                  Icons.schedule,
                  _pickTime,
                ),
              ],
            ),
            const SizedBox(height: 20),
            TechButton(
              text: _busy ? 'جاري الإرسال...' : 'إرسال الاقتراح',
              onPressed: _busy ? () {} : _send,
            ),
          ],
        ),
      ),
    );
  }
}

class TechProposalEntry extends StatelessWidget {
  final String requestId;

  const TechProposalEntry({super.key, required this.requestId});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('Requests')
          .doc(requestId)
          .snapshots(),
      builder: (context, snap) {
        final d = snap.data?.data();
        if (d == null) return const SizedBox.shrink();
        final status = (d['status'] ?? '').toString();
        final n = (d['requestNumber'] ?? 0) as int;
        final p = ProposalData.fromMap(d['proposal']);

        if (status == 'accepted') {
          return Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: TechCard(
              borderColor: AppColors.border,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'اتفقت مع العميل؟ ابعتله السعر والميعاد.',
                      style: TextStyle(fontSize: 13, color: AppColors.text),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                      final ok = await showTechProposalSheet(
                        context,
                        n,
                        requestId,
                      );
                      if (ok && context.mounted) {
                        techSnack(context, 'الاقتراح اتبعت للعميل');
                      }
                    },
                    child: const Text('ابعت اقتراح'),
                  ),
                ],
              ),
            ),
          );
        }

        if ((status == 'proposed' ||
                status == 'agreed' ||
                status == 'on_the_way' ||
                status == 'tech_done') &&
            p != null) {
          final agreed = status != 'proposed';
          return Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: TechCard(
              borderColor: agreed ? AppColors.success : AppColors.primary,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    status == 'tech_done'
                        ? 'خلّصت الشغل، مستني تأكيد العميل'
                        : agreed
                        ? 'العميل وافق، تم الاتفاق'
                        : 'اقتراحك مستني رد العميل',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: agreed ? AppColors.success : AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'السعر ${p.priceLabel} · المدة ${p.hoursLabel} · ${formatVisit(p.visitDate, p.visitTime)}',
                    style: TextStyle(fontSize: 12, color: AppColors.textSoft),
                  ),
                  if (status == 'on_the_way' || status == 'agreed') ...[
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () async {
                          try {
                            await RequestsService.techDone(requestId);
                          } catch (e) {
                            if (context.mounted) {
                              techSnack(context, 'حصلت مشكلة: $e');
                            }
                          }
                        },
                        child: const Text('خلّصت الخدمة'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }

        if (status == 'completed' || status == 'rated') {
          return Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: TechCard(
              borderColor: AppColors.success,
              child: Text(
                'تمت الخدمة بنجاح',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.success,
                ),
              ),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
