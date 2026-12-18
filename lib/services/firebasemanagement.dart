import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/models/servicerequest_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Firebasemanagement {
  Future<String> add_service_request(ServiceRequestModel requestModel) async {
    final firestore = FirebaseFirestore.instance;
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception("User is not logged in");
    }

    final clientDoc = await firestore.collection('users').doc(user.uid).get();
    final clientName = (clientDoc.data()?['name'] ?? '') as String;
    final techDoc = await firestore
        .collection('technicians')
        .doc(requestModel.technician_id)
        .get();
    final technicianName = (techDoc.data()?['name'] ?? '') as String;

    final counter = firestore.collection("Counters").doc("Requests");
    final request = firestore.collection("Requests").doc();
    int number = 0;

    await firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(counter);
      final lastNumber = (snapshot.data()?['lastNumber'] ?? 0) as num;

      number = lastNumber.toInt() + 1;
      final data = requestModel.toMap();

      data['client_id'] = user.uid;
      data['requestNumber'] = number;
      data['clientName'] = clientName;
      data['technicianName'] = technicianName;
      data['status'] = 'pending';

      transaction.set(counter, {'lastNumber': number});
      transaction.set(request, data);
    });

    await firestore
        .collection('technicians')
        .doc(requestModel.technician_id)
        .collection('notifications')
        .add({
          'text': 'طلب جديد #$number من $clientName',
          'createdAt': FieldValue.serverTimestamp(),
          'read': false,
          'requestId': request.id,
        });

    return request.id;
  }

  Future<List<ServiceRequestModel>> get_service_requests() async {
    String id = FirebaseAuth.instance.currentUser!.uid;
    List<ServiceRequestModel> requests = [];

    final data = await FirebaseFirestore.instance
        .collection("Requests")
        .where("client_id", isEqualTo: id)
        .get();

    for (var doc in data.docs) {
      requests.add(ServiceRequestModel.fromMap(doc.data(), doc.id));
    }
    return requests;
  }
}
