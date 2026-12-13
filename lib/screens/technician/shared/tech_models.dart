class TechRegisterData {
  String name = '';
  String phone = '';
  String email = '';
  String password = '';
  String? personalPhotoPath;
  String? idFrontPath;
  String? idBackPath;
  String jobType = '';
  String priceType = 'بالساعة';
  String price = '';
  String experience = '';
  String governorate = 'الشرقية';
  List<String> cities = [];
  String bio = '';
  bool agreedToTerms = false;
}

class TechRequest {
  final String number;
  final String customerName;
  final String customerArea;
  final String problem;
  final String time;
  final int photosCount;

  TechRequest({
    required this.number,
    required this.customerName,
    required this.customerArea,
    required this.problem,
    required this.time,
    this.photosCount = 0,
  });
}


final TechRequest sampleRequest = TechRequest(
  number: '1014',
  customerName: 'Nour Elsayed',
  customerArea: 'الزقازيق، الشرقية',
  problem: 'فيشة في الصالة مش بتشتغل، ومحتاج كابل جديد.',
  time: '24 نوفمبر · 1:04 م',
  photosCount: 1,
);

const String sampleTechNewName = 'سامح عبد الله';
const String sampleTechWithRequestName = 'علي محمود';

