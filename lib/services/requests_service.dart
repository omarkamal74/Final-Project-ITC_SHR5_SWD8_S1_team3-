import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:final_project/models/proposal_model.dart';

class RequestsService {
  static FirebaseFirestore get _db => FirebaseFirestore.instance;

  static DocumentReference _req(String id) =>
      _db.collection('Requests').doc(id);

  static Future _load(String id) async {
    final d = await _req(id).get();
    if (!d.exists || d.data() == null) throw Exception('الطلب غير موجود');
    return d.data()!;
  }

  static void _notify(
    WriteBatch b, {
    required bool toTechnician,
    required String uid,
    required String text,
    required String requestId,
  }) {
    if (uid.isEmpty) return;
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

  static void _systemMessage(WriteBatch b, String requestId, String text) {
    final chat = _db.collection('chats').doc(requestId);
    b.set(chat.collection('messages').doc(), {
      'text': text,
      'type': 'system',
      'sender_id': FirebaseAuth.instance.currentUser?.uid ?? '',
      'createdAt': FieldValue.serverTimestamp(),
    });
    b.set(chat, {
      'lastMessage': text,
      'lastMessageAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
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
    _notify(
      b,
      toTechnician: notifyTechnician,
      uid:
          (notifyTechnician ? r['technician_id'] : r['client_id'] ?? '')
              as String,
      text: text(n),
      requestId: id,
    );
    await b.commit();
  }

  static Future<void> accept(String id) async {
    final r = await _load(id);
    final n = (r['requestNumber'] ?? 0) as int;
    final b = _db.batch();
    b.update(_req(id), {
      'status': 'accepted',
      'updatedAt': FieldValue.serverTimestamp(),
    });
    b.set(_db.collection('chats').doc(id), {
      'client_id': r['client_id'],
      'technician_id': r['technician_id'],
      'requestNumber': n,
      'clientName': r['clientName'] ?? '',
      'technicianName': r['technicianName'] ?? '',
      'lastMessage': '',
      'lastMessageAt': FieldValue.serverTimestamp(),
    });
    _notify(
      b,
      toTechnician: false,
      uid: (r['client_id'] ?? '') as String,
      text: 'الفني قبل طلبك #$n، اتفق معاه في الشات',
      requestId: id,
    );
    await b.commit();
  }

  static Future<void> decline(String id, {String reason = ''}) => _change(
    id,
    'declined',
    notifyTechnician: false,
    text: (n) => 'الفني اعتذر عن الطلب #$n',
    extra: {'declineReason': reason},
  );

  static Future<void> onTheWay(String id) async {
    final r = await _load(id);
    final n = (r['requestNumber'] ?? 0) as int;
    final b = _db.batch();
    b.update(_req(id), {
      'status': 'on_the_way',
      'updatedAt': FieldValue.serverTimestamp(),
    });
    _systemMessage(b, id, 'الفني في الطريق إليك');
    _notify(
      b,
      toTechnician: false,
      uid: (r['client_id'] ?? '') as String,
      text: 'الفني في الطريق للطلب #$n',
      requestId: id,
    );
    await b.commit();
  }

  static Future<void> sendProposal(
    String requestId,
    ProposalData proposal,
  ) async {
    final r = await _load(requestId);
    final n = (r['requestNumber'] ?? 0) as int;
    final b = _db.batch();
    b.update(_req(requestId), {
      'status': 'proposed',
      'proposal': proposal.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    _systemMessage(
      b,
      requestId,
      'الفني بعت اقتراح: ${proposal.priceLabel} ·${proposal.hoursLabel}',
    );
    _notify(
      b,
      toTechnician: false,
      uid: (r['client_id'] ?? '') as String,
      text: 'الفني بعتلك اقتراح على الطلب #$n',
      requestId: requestId,
    );
    await b.commit();
  }

  static Future<void> acceptProposal(String requestId) async {
    final r = await _load(requestId);
    final n = (r['requestNumber'] ?? 0) as int;
    final p = ProposalData.fromMap(r['proposal']);
    final b = _db.batch();

    b.update(_req(requestId), {
      'status': 'on_the_way',
      'updatedAt': FieldValue.serverTimestamp(),
      if (p != null) ...{
        'agreedPrice': p.price,
        'visitDate': Timestamp.fromDate(p.visitDate),
        'visitTime': '${p.visitTime.hour}:${p.visitTime.minute}',
      },
    });
    _systemMessage(b, requestId, 'تم تأكيد الاتفاق · الفني في الطريق');
    _notify(
      b,
      toTechnician: true,
      uid: (r['technician_id'] ?? '') as String,
      text: 'العميل وافق على اقتراحك للطلب #$n',
      requestId: requestId,
    );
    await b.commit();
  }

  static Future<void> rejectProposal(String requestId) async {
    final r = await _load(requestId);
    final n = (r['requestNumber'] ?? 0) as int;
    final b = _db.batch();

    b.update(_req(requestId), {
      'status': 'accepted',
      'proposal': FieldValue.delete(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    _systemMessage(b, requestId, 'العميل رفض الاقتراح · تقدر تبعت اقتراح جديد');
    _notify(
      b,
      toTechnician: true,
      uid: (r['technician_id'] ?? '') as String,
      text: 'العميل رفض الاقتراح على الطلب #$n',
      requestId: requestId,
    );
    await b.commit();
  }

  static Future<void> techDone(String requestId) async {
    final r = await _load(requestId);
    final n = (r['requestNumber'] ?? 0) as int;
    final b = _db.batch();

    b.update(_req(requestId), {
      'status': 'tech_done',
      'updatedAt': FieldValue.serverTimestamp(),
    });
    _systemMessage(b, requestId, 'الفني أنهى الخدمة · في انتظار تأكيد العميل');
    _notify(
      b,
      toTechnician: false,
      uid: (r['client_id'] ?? '') as String,
      text: 'الفني خلّص الخدمة للطلب #$n، أكّد الاستلام',
      requestId: requestId,
    );
    await b.commit();
  }

  static Future<void> confirmCompletion(String requestId) async {
    final r = await _load(requestId);
    final n = (r['requestNumber'] ?? 0) as int;
    final b = _db.batch();

    b.update(_req(requestId), {
      'status': 'completed',
      'updatedAt': FieldValue.serverTimestamp(),
    });
    _systemMessage(b, requestId, 'تم تأكيد إتمام الخدمة بنجاح');
    _notify(
      b,
      toTechnician: true,
      uid: (r['technician_id'] ?? '') as String,
      text: 'العميل أكّد إتمام الخدمة للطلب #$n',
      requestId: requestId,
    );
    await b.commit();
  }

  static Future<void> cancel(String id) => _change(
    id,
    'cancelled',
    notifyTechnician: true,
    text: (n) => 'العميل لغى الطلب #$n',
  );

  static Future<void> rate(String id, int stars, String review) async {
    final r = await _load(id);
    final n = (r['requestNumber'] ?? 0) as int;
    final techId = (r['technician_id'] ?? '') as String;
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
    _notify(
      b,
      toTechnician: true,
      uid: techId,
      text: 'العميل قيّمك $stars نجوم على الطلب #$n',
      requestId: id,
    );
    await b.commit();
    try {
      await _db
          .collection('technicians')
          .doc(techId)
          .collection('reviews')
          .doc(id)
          .set({
            'rating': stars,
            'review': review,
            'clientName': r['clientName'] ?? '',
            'createdAt': FieldValue.serverTimestamp(),
          });
    } catch (_) {}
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
    _notify(
      b,
      toTechnician: !isTechnician,
      uid: (isTechnician ? r['client_id'] : r['technician_id'] ?? '') as String,
      text: 'رسالة جديدة على الطلب #$n',
      requestId: requestId,
    );
    await b.commit();
  }
}
