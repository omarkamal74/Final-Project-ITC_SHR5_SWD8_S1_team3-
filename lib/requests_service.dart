import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RequestsService {
  static FirebaseFirestore get _db => FirebaseFirestore.instance;

  static DocumentReference<Map<String, dynamic>> _req(String id) =>
      _db.collection('Requests').doc(id);

  static Future<Map<String, dynamic>> _load(String id) async {
    final d = await _req(id).get();
    if (!d.exists || d.data() == null) throw Exception('الطلب غير موجود');
    return d.data()!;
  }

  static void _notify(WriteBatch b,
      {required bool toTechnician,
      required String uid,
      required String text,
      required String requestId}) {
    final ref = _db
        .collection(toTechnician ? 'technicians' : 'users')
        .doc(uid)
        .collection('notifications')
        .doc();
    b.set(ref, {
      'text': text,
      'createdAt': FieldValue.serverTimestamp(),
      'read': false,
      'requestId': requestId,
    });
  }

  static Future<void> _change(
    String id,
    String status, {
    required bool notifyTechnician,
    required String Function(int n) text,
    Map<String, dynamic> extra = const {},
  }) async {
    final r = await _load(id);
    final n = (r['requestNumber'] ?? 0) as int;
    final b = _db.batch();
    b.update(_req(id), {
      'status': status,
      'updatedAt': FieldValue.serverTimestamp(),
      ...extra,
    });
    _notify(b,
        toTechnician: notifyTechnician,
        uid: (notifyTechnician ? r['technician_id'] : r['client_id']) as String,
        text: text(n),
        requestId: id);
    await b.commit();
  }

  static Future<void> accept(String id) async {
    final r = await _load(id);
    final n = (r['requestNumber'] ?? 0) as int;
    final b = _db.batch();
    b.update(_req(id),
        {'status': 'accepted', 'updatedAt': FieldValue.serverTimestamp()});
    b.set(_db.collection('chats').doc(id), {
      'client_id': r['client_id'],
      'technician_id': r['technician_id'],
      'requestNumber': n,
      'clientName': r['clientName'] ?? '',
      'technicianName': r['technicianName'] ?? '',
      'lastMessage': '',
      'lastMessageAt': FieldValue.serverTimestamp(),
    });
    _notify(b,
        toTechnician: false,
        uid: r['client_id'] as String,
        text: 'الفني قبل طلبك #$n، اتفق معاه في الشات',
        requestId: id);
    await b.commit();
  }

  static Future<void> decline(String id, {String reason = ''}) =>
      _change(id, 'declined',
          notifyTechnician: false,
          text: (n) => 'الفني اعتذر عن الطلب #$n',
          extra: {'declineReason': reason});

  static Future<void> onTheWay(String id) => _change(id, 'on_the_way',
      notifyTechnician: false, text: (n) => 'الفني في الطريق ليك (طلب #$n)');

  static Future<void> techDone(String id) => _change(id, 'tech_done',
      notifyTechnician: false,
      text: (n) => 'الفني بيقول إنه خلّص طلب #$n، أكّد استلامك للخدمة');

  static Future<void> confirmCompletion(String id) => _change(id, 'completed',
      notifyTechnician: true,
      text: (n) => 'العميل أكّد إتمام الخدمة #$n');

  static Future<void> cancel(String id) => _change(id, 'cancelled',
      notifyTechnician: true, text: (n) => 'العميل لغى الطلب #$n');

  static Future<void> rate(String id, int stars, String review) async {
    final r = await _load(id);
    final n = (r['requestNumber'] ?? 0) as int;
    final techId = r['technician_id'] as String;
    final b = _db.batch();
    b.update(_req(id), {
      'status': 'rated',
      'rating': stars,
      'review': review,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    b.update(_db.collection('technicians').doc(techId), {
      'ratingSum': FieldValue.increment(stars),
      'ratingCount': FieldValue.increment(1),
    });
    _notify(b,
        toTechnician: true,
        uid: techId,
        text: 'العميل قيّمك $stars نجوم على الطلب #$n',
        requestId: id);
    await b.commit();
  }

  static Future<void> sendMessage({
    required String requestId,
    required String text,
    required bool isTechnician,
  }) async {
    final r = await _load(requestId);
    final n = (r['requestNumber'] ?? 0) as int;
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final chat = _db.collection('chats').doc(requestId);
    final b = _db.batch();
    b.set(chat.collection('messages').doc(), {
      'text': text,
      'sender_id': uid,
      'createdAt': FieldValue.serverTimestamp(),
    });
    b.update(chat, {
      'lastMessage': text,
      'lastMessageAt': FieldValue.serverTimestamp(),
    });
    _notify(b,
        toTechnician: !isTechnician,
        uid: (isTechnician ? r['client_id'] : r['technician_id']) as String,
        text: 'رسالة جديدة على الطلب #$n',
        requestId: requestId);
    await b.commit();
  }
}
