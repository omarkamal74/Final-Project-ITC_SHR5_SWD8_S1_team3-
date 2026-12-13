import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:final_project/theme/app_colors.dart';
import 'package:final_project/screens/technician/shared/tech_models.dart';
import 'package:final_project/screens/technician/shared/tech_widgets.dart';
import 'package:final_project/screens/technician/register/t02_terms_screen.dart';
import 'package:final_project/screens/technician/register/t04_pending_screen.dart';

// ==========================================================
// T01 - إنشاء حساب فني (فاضي)
// T03 - إنشاء حساب (بعد التعبئة) = نفس الشاشة لكن فيها بيانات
// لو بعتّ initialData بيتملّى الفورم، ولو مبعتّش بيبقى فاضي
// ==========================================================
class TechRegisterFormScreen extends StatefulWidget {
  final TechRegisterData? initialData;

  TechRegisterFormScreen({this.initialData});

  @override
  State<TechRegisterFormScreen> createState() => _TechRegisterFormScreenState();
}

class _TechRegisterFormScreenState extends State<TechRegisterFormScreen> {
  final ImagePicker picker = ImagePicker();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController bioController = TextEditingController();

  String? personalPhotoPath;
  String? idFrontPath;
  String? idBackPath;
  String selectedJob = '';
  String priceType = 'بالساعة';
  String governorate = 'الشرقية';
  List<String> selectedCities = [];
  bool agreedToTerms = false;

  // أنواع الشغل زي Figma بالترتيب
  final List<Map<String, dynamic>> jobs = [
    {'name': 'تكييف وتبريد', 'icon': Icons.ac_unit},
    {'name': 'سباكة', 'icon': Icons.water_drop_outlined},
    {'name': 'كهرباء', 'icon': Icons.bolt},
    {'name': 'نجارة', 'icon': Icons.construction},
    {'name': 'نقاشة ودهانات', 'icon': Icons.format_paint_outlined},
    {'name': 'أجهزة منزلية', 'icon': Icons.build_outlined},
    {'name': 'تنظيف', 'icon': Icons.cleaning_services_outlined},
    {'name': 'خدمات أخرى', 'icon': Icons.handyman_outlined},
  ];

  final List<String> governorates = ['الشرقية'];
  final List<String> cities = ['الزقازيق', 'بلبيس', 'العاشر من رمضان'];

  @override
  void initState() {
    super.initState();
    TechRegisterData? data = widget.initialData;
    if (data != null) {
      nameController.text = data.name;
      phoneController.text = data.phone;
      emailController.text = data.email;
      passwordController.text = data.password;
      priceController.text = data.price;
      experienceController.text = data.experience;
      bioController.text = data.bio;
      personalPhotoPath = data.personalPhotoPath;
      idFrontPath = data.idFrontPath;
      idBackPath = data.idBackPath;
      selectedJob = data.jobType;
      priceType = data.priceType;
      governorate = data.governorate;
      selectedCities = List<String>.from(data.cities);
      agreedToTerms = data.agreedToTerms;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    priceController.dispose();
    experienceController.dispose();
    bioController.dispose();
    super.dispose();
  }

  // اختيار صورة من المعرض. الشرط: ترجع المسار ونعرضه في الخانة
  Future<String?> pickImage() async {
    final XFile? file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    return file?.path;
  }

  Future<void> pickPersonalPhoto() async {
    String? path = await pickImage();
    if (path != null) {
      setState(() => personalPhotoPath = path);
    }
  }

  Future<void> pickIdFront() async {
    String? path = await pickImage();
    if (path != null) {
      setState(() => idFrontPath = path);
    }
  }

  Future<void> pickIdBack() async {
    String? path = await pickImage();
    if (path != null) {
      setState(() => idBackPath = path);
    }
  }

  // الضغط على "الشروط والأحكام" بيفتح T02. لو وافق بترجع true والخانة بتتعلم لوحدها
  Future<void> openTerms() async {
    final bool? accepted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => TechTermsScreen()),
    );
    if (accepted == true) {
      setState(() => agreedToTerms = true);
    }
  }

  // زرار "إنشاء حساب": بيتأكد من البيانات، وبعدين يروح T04
  void submit() {
    if (nameController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      techSnack(context, 'املا البيانات الأساسية الأول');
      return;
    }
    if (selectedJob.isEmpty) {
      techSnack(context, 'اختار نوع الشغل');
      return;
    }
    if (idFrontPath == null || idBackPath == null) {
      techSnack(context, 'ارفع صورة الوش الأمامي والخلفي للبطاقة');
      return;
    }
    if (!agreedToTerms) {
      techSnack(context, 'لازم توافق على الشروط والأحكام');
      return;
    }

    TechRegisterData data = TechRegisterData();
    data.name = nameController.text.trim();
    data.phone = phoneController.text.trim();
    data.email = emailController.text.trim();
    data.password = passwordController.text.trim();
    data.personalPhotoPath = personalPhotoPath;
    data.idFrontPath = idFrontPath;
    data.idBackPath = idBackPath;
    data.jobType = selectedJob;
    data.priceType = priceType;
    data.price = priceController.text.trim();
    data.experience = experienceController.text.trim();
    data.governorate = governorate;
    data.cities = selectedCities;
    data.bio = bioController.text.trim();
    data.agreedToTerms = agreedToTerms;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => TechPendingScreen()),
    );
  }

  Widget sectionTitle(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8, top: 4),
      child: Text(text, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
    );
  }

  Widget priceToggle(String type) {
    final bool selected = priceType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => priceType = type),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            type,
            style: TextStyle(
              fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              color: selected ? AppColors.text : AppColors.textSoft,
            ),
          ),
        ),
      ),
    );
  }

  Widget jobTile(Map<String, dynamic> job) {
    final String name = job['name'] as String;
    final bool selected = selectedJob == name;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedJob = name),
        child: Container(
          margin: EdgeInsets.all(4),
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary.withValues(alpha: 0.12) : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Column(
            children: [
              Icon(job['icon'] as IconData, color: AppColors.primary),
              SizedBox(height: 6),
              Text(name,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إنشاء حساب فني'),
        backgroundColor: AppColors.bg,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورتك (اختياري)
            TechCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('صورتك (اختياري)'),
                  TechPhotoTile(
                    label: 'ارفع صورة شخصية',
                    subtitle: 'تظهر للعميل (مش إلزامي)',
                    imagePath: personalPhotoPath,
                    onTap: pickPersonalPhoto,
                    isCircle: false,
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),

            // بياناتك
            TechCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('بياناتك'),
                  TechField(
                    label: 'الاسم بالكامل',
                    hint: 'الاسم بالكامل',
                    controller: nameController,
                  ),
                  SizedBox(height: 12),
                  TechField(
                    label: 'رقم الموبايل',
                    hint: 'رقم الموبايل',
                    controller: phoneController,
                    keyboard: TextInputType.phone,
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),

            // بيانات الدخول
            TechCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('بيانات الدخول'),
                  TechField(
                    label: 'الإيميل',
                    hint: 'you@example.com',
                    controller: emailController,
                    keyboard: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 12),
                  TechField(
                    label: 'كلمة السر',
                    hint: 'كلمة السر (8 حروف على الأقل)',
                    controller: passwordController,
                    isPassword: true,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'البريد وكلمة السر دول اللي هتدخل بيهم على التطبيق بعد ما تراجع طلبك.',
                    style: TextStyle(color: AppColors.textSoft, fontSize: 12, height: 1.5),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            // نوع الشغل
            sectionTitle('نوع الشغل'),
            Row(
              children: [
                jobTile(jobs[0]),
                jobTile(jobs[1]),
                jobTile(jobs[2]),
                jobTile(jobs[3]),
              ],
            ),
            Row(
              children: [
                jobTile(jobs[4]),
                jobTile(jobs[5]),
                jobTile(jobs[6]),
                jobTile(jobs[7]),
              ],
            ),
            SizedBox(height: 16),

            // السعر
            TechCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('السعر'),
                  Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.inputBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        priceToggle('بالساعة'),
                        priceToggle('بالاتفاق'),
                      ],
                    ),
                  ),
                  SizedBox(height: 12),
                  TechField(
                    label: 'سعر الساعة بالجنيه',
                    hint: 'سعر الساعة بالجنيه',
                    controller: priceController,
                    keyboard: TextInputType.number,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'الأسعار بدون مواد — المواد بتتحسب للعميل بعد المعاينة بموافقته.',
                    style: TextStyle(color: AppColors.textSoft, fontSize: 12, height: 1.5),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            // خبرتك ومناطقك
            TechCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('خبرتك ومناطقك'),
                  TechField(
                    label: 'سنين الخبرة',
                    hint: 'سنين الخبرة',
                    controller: experienceController,
                    keyboard: TextInputType.number,
                  ),
                  SizedBox(height: 12),
                  Text('المحافظة',
                      style: TextStyle(color: AppColors.textSoft, fontSize: 12)),
                  SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    value: governorate,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.inputBg,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    items: governorates
                        .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => governorate = value);
                    },
                  ),
                  SizedBox(height: 12),
                  Text('المدن اللي بتغطيها',
                      style: TextStyle(color: AppColors.textSoft, fontSize: 12)),
                  SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: cities.map((city) {
                      return FilterChip(
                        label: Text(city),
                        selected: selectedCities.contains(city),
                        onSelected: (value) {
                          setState(() {
                            if (value) {
                              selectedCities.add(city);
                            } else {
                              selectedCities.remove(city);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 12),
                  TechField(
                    label: 'نبذة قصيرة عن شغلك',
                    hint: 'اكتب نبذة قصيرة عن شغلك',
                    controller: bioController,
                    maxLines: 4,
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            // بطاقة الرقم القومي
            sectionTitle('بطاقة الرقم القومي'),
            Row(
              children: [
                Expanded(
                  child: TechPhotoTile(
                    label: 'الوش الأمامي',
                    subtitle: 'صورة واضحة',
                    imagePath: idFrontPath,
                    onTap: pickIdFront,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: TechPhotoTile(
                    label: 'الوش الخلفي',
                    subtitle: 'صورة واضحة',
                    imagePath: idBackPath,
                    onTap: pickIdBack,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              'الصور بتتخزن بشكل خاص وبيشوفها فريق المراجعة بس.',
              style: TextStyle(color: AppColors.textSoft, fontSize: 12),
            ),
            SizedBox(height: 20),

            // الموافقة على الشروط
            InkWell(
              onTap: openTerms,
              child: Row(
                children: [
                  Icon(
                    agreedToTerms ? Icons.check_box : Icons.check_box_outline_blank,
                    color: agreedToTerms ? AppColors.primary : AppColors.textSoft,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'موافق على الشروط والأحكام — افتحها واضغط موافق وهتلاقي الخانة اتأكدت لوحدها.',
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            TechButton(text: 'إنشاء حساب', onPressed: submit),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}