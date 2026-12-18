import 'package:flutter/material.dart';

enum RequestTab { active, finished, cancelled }

class RequestStatusInfo {
  final String label;
  final Color color;
  final Color bg;
  final RequestTab tab;
  const RequestStatusInfo(this.label, this.color, this.bg, this.tab);
}

const _green = Color(0xff1E9E6A);
const _greenBg = Color(0xffE8F6F0);
const _red = Color(0xffC0392B);
const _redBg = Color(0xffFDECEB);
const _amber = Color(0xffD9822B);
const _amberBg = Color(0xffFDF3E6);
const _teal = Color(0xff195b66);
const _tealBg = Color(0xffEAF4F6);

RequestStatusInfo statusInfo(String status) {
  switch (status) {
    case 'accepted':
      return RequestStatusInfo(
        'الفني قبل الطلب',
        _teal,
        _tealBg,
        RequestTab.active,
      );
    case 'proposed':
      return RequestStatusInfo(
        'في انتظار الرد على الاقتراح',
        _amber,
        _amberBg,
        RequestTab.active,
      );
    case 'agreed':
      return RequestStatusInfo(
        'تم الاتفاق',
        _green,
        _greenBg,
        RequestTab.active,
      );
    case 'on_the_way':
      return RequestStatusInfo(
        'الفني في الطريق',
        _teal,
        _tealBg,
        RequestTab.active,
      );
    case 'tech_done':
      return RequestStatusInfo(
        'الفني خلّص · في انتظار تأكيدك',
        _amber,
        _amberBg,
        RequestTab.active,
      );
    case 'completed':
      return RequestStatusInfo(
        'تمت الخدمة',
        _green,
        _greenBg,
        RequestTab.finished,
      );
    case 'rated':
      return RequestStatusInfo(
        'تمت الخدمة · تم التقييم',
        _green,
        _greenBg,
        RequestTab.finished,
      );
    case 'declined':
      return RequestStatusInfo(
        'اعتذر الفني',
        _red,
        _redBg,
        RequestTab.cancelled,
      );
    case 'cancelled':
      return RequestStatusInfo('ملغي', _red, _redBg, RequestTab.cancelled);
    default:
      return RequestStatusInfo(
        'في انتظار الفني',
        _amber,
        _amberBg,
        RequestTab.active,
      );
  }
}

const _months = [
  'يناير',
  'فبراير',
  'مارس',
  'أبريل',
  'مايو',
  'يونيو',
  'يوليو',
  'أغسطس',
  'سبتمبر',
  'أكتوبر',
  'نوفمبر',
  'ديسمبر',
];

String _arabicDigits(int n) {
  const d = '٠١٢٣٤٥٦٧٨٩';
  return n.toString().split('').map((c) => d[int.parse(c)]).join();
}

String formatSent(DateTime d) {
  final h12 = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final m = d.minute.toString().padLeft(2, '0');
  final ap = d.hour >= 12 ? 'م' : 'ص';
  return 'اتبعت ${_arabicDigits(d.day)} ${_months[d.month - 1]} · $h12:$m $ap';
}

String relativeTime(DateTime d) {
  final diff = DateTime.now().difference(d);
  if (diff.inMinutes < 1) return 'دلوقتي';
  if (diff.inMinutes < 60) return 'من ${diff.inMinutes} دقيقة';
  if (diff.inHours < 24) return 'من ${diff.inHours} ساعة';
  if (diff.inDays < 7) return 'من ${diff.inDays} يوم';
  return '${d.day}/${d.month}/${d.year}';
}

enum TechTab { fresh, active, done }

TechTab techTabOf(String status) {
  switch (status) {
    case 'pending':
      return TechTab.fresh;
    case 'accepted':
    case 'proposed':
    case 'agreed':
    case 'on_the_way':
    case 'tech_done':
      return TechTab.active;
    default:
      return TechTab.done;
  }
}

String formatVisit(DateTime d, TimeOfDay t) {
  final h12 = t.hour % 12 == 0 ? 12 : t.hour % 12;
  final m = t.minute.toString().padLeft(2, '0');
  final ap = t.hour >= 12 ? 'م' : 'ص';
  return '${_arabicDigits(d.day)} ${_months[d.month - 1]} · $h12:$m $ap';
}
