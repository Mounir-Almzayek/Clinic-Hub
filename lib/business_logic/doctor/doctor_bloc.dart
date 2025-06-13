import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/doctor_info.dart';
import '../../data/models/speciality_model.dart';
import 'doctor_event.dart';
import 'doctor_state.dart';

class DoctorBloc extends Bloc<DoctorEvent, DoctorState> {
  final AsyncRunner<List<DoctorInfo>> doctorRunner = AsyncRunner();

  final List<DoctorInfo> _allDoctors = [
    DoctorInfo(
      id: '1',
      nameAr: 'د. أحمد علي',
      nameEn: 'Dr. Ahmad Ali',
      imageUrl:
          'https://tse4.mm.bing.net/th/id/OIP.lw8YmaVgIKLjT6BVTpTinAHaHk?cb=iwp1&rs=1&pid=ImgDetMain',
      bioAr:
          'د. أحمد علي هو طبيب عيون متمرس بخبرة تمتد لأكثر من 15 عامًا في تشخيص وعلاج أمراض العيون المختلفة. يتميز بمهارته العالية في إجراء جراحات تصحيح النظر مثل الليزك، ويقدم رعاية دقيقة للمرضى الذين يعانون من مشاكل الشبكية والجلوكوما. يؤمن بأن الوقاية خير من العلاج، لذا يحرص على تقديم استشارات شخصية للحفاظ على صحة العين، بالإضافة إلى اتباع أحدث التقنيات العالمية لضمان أفضل النتائج الطبية.  ',
      bioEn:
          'Dr. Ahmad Ali is an experienced ophthalmologist with over 15 years of expertise in diagnosing and treating various eye conditions. He is highly skilled in performing refractive surgeries such as LASIK and provides specialized care for patients with retinal disorders and glaucoma. Believing that prevention is better than cure, he offers personalized consultations to maintain optimal eye health while utilizing the latest global advancements in ophthalmology.  ',
      specialitys: [
        SpecialityModel(
            id: '1',
            nameAr: 'قلب',
            nameEn: 'Cardiology',
            iconUrl: 'https://www.svgrepo.com/show/525946/heart-pulse.svg'),
        SpecialityModel(
            id: '2',
            nameAr: 'أسنان',
            nameEn: 'Dentistry',
            iconUrl: 'https://www.svgrepo.com/show/366722/dentist.svg'),
      ],
      workingHours: '8:00 - 4:00 ',
    ),
    DoctorInfo(
      id: '2',
      nameAr: 'د. مريم سعيد',
      nameEn: 'Dr. Mariam Said',
      imageUrl:
          'https://tse4.mm.bing.net/th/id/OIP.lZLlIqG8gF2PtUc70RaKoQHaIL?cb=iwp1&w=800&h=884&rs=1&pid=ImgDetMain',
      bioAr:
          'د. مريم سعيد طبيبة أسنان متميزة في مجال تقويم وتجميل الأسنان، حيث تمتلك خبرة واسعة في تصميم الابتسامة المثالية باستخدام أحدث التقنيات مثل الفينير وزراعة الأسنان. تهتم بشكل خاص بصحة أسنان الأطفال، وتحرص على جعل تجربة زيارة العيادة مريحة وسلسة دون قلق. إلى جانب عملها الطبي، تقدم برامج توعية حول أهمية العناية اليومية بالأسنان للحفاظ على صحة الفم والابتسامة الجميلة مدى الحياة.  ',
      bioEn:
          'Dr. Mariam Said is a distinguished dentist specializing in orthodontics and cosmetic dentistry. With extensive expertise in smile design, she employs advanced techniques such as veneers and dental implants to create the perfect aesthetic. She is particularly dedicated to children\'s dental health, ensuring their visits are stress-free and comfortable. Alongside her medical practice, she actively educates the community on daily oral care to maintain lifelong dental health and a radiant smile.  ',
      specialitys: [
        SpecialityModel(
            id: '3',
            nameAr: 'عيون',
            nameEn: 'Ophthalmology',
            iconUrl: 'https://www.svgrepo.com/show/525334/eye.svg'),
        SpecialityModel(
            id: '4',
            nameAr: 'أعصاب',
            nameEn: 'Neurology',
            iconUrl: 'https://www.svgrepo.com/show/482780/brain-3.svg'),
      ],
      workingHours: '8:00 - 4:00 ',
    ),
    DoctorInfo(
      id: '3',
      nameAr: 'د. محمد خالد',
      nameEn: 'Dr. Mohamed Khaled',
      imageUrl:
          'https://tse1.mm.bing.net/th/id/OIP.Xe8ASL8ht9We_5LKJ2yeRgHaHa?cb=iwp1&w=626&h=626&rs=1&pid=ImgDetMain',
      bioAr:
          'د. محمد خالد هو أحد أبرز أخصائيي القلب، يتمتع بخبرة طويلة في علاج أمراض القلب والشرايين، ويستخدم أحدث التقنيات في القسطرة القلبية والتدخلات الجراحية الدقيقة. يركز على الوقاية من أمراض القلب من خلال التوجيه نحو أسلوب حياة صحي، ويحرص دائمًا على تقديم استراتيجيات علاجية متقدمة للحالات المستعصية. يشتهر بأسلوبه الهادئ والمطمئن، مما يجعل مرضاه يشعرون بالأمان والثقة أثناء تلقيهم العلاج.',
      bioEn:
          'Dr. Mohamed Khaled is a renowned cardiologist with extensive expertise in treating cardiovascular diseases. He utilizes cutting-edge techniques in cardiac catheterization and minimally invasive surgeries to provide optimal patient care. Dedicated to heart disease prevention, he emphasizes a healthy lifestyle and offers advanced treatment strategies for complex cases. Known for his calm and reassuring approach, he ensures his patients feel safe and confident throughout their medical journey.  ',
      specialitys: [
        SpecialityModel(
            id: '5',
            nameAr: 'أطفال',
            nameEn: 'Pediatrics',
            iconUrl: 'https://www.svgrepo.com/show/487041/baby.svg'),
        SpecialityModel(
            id: '6',
            nameAr: 'عظام',
            nameEn: 'Orthopedics',
            iconUrl: 'https://www.svgrepo.com/show/237548/bones-pet.svg'),
      ],
      workingHours: '8:00 - 4:00 ',
    ),
  ];

  DoctorBloc() : super(DoctorInitial()) {
    on<LoadDoctorsBySpeciality>(_onLoadBySpec);
    on<SearchDoctors>(_onSearch);
  }

  Future<void> _onLoadBySpec(
      LoadDoctorsBySpeciality event, Emitter<DoctorState> emit) async {
    await doctorRunner.run(
      onStart: () {
        emit(DoctorLoading());
      },
      task: (_) async {
        await Future.delayed(const Duration(milliseconds: 500));
        final docs = _allDoctors
            .where((doc) =>
                doc.specialitys.any((s) => s.id == event.speciality.id))
            .toList();
        for (var doc in docs) {
          for (var spec in doc.specialitys) {
            spec.isSelected = spec.id == event.speciality.id;
          }
        }
        return docs;
      },
      onSuccess: (docs) => emit(DoctorsLoaded(docs)),
      onError: (err) => emit(DoctorError(err.toString())),
    );
  }

  Future<void> _onSearch(SearchDoctors event, Emitter<DoctorState> emit) async {
    emit(DoctorLoading());
    await doctorRunner.run(
      task: (_) async {
        await Future.delayed(const Duration(milliseconds: 400));
        return _allDoctors
            .where((d) =>
                d.nameAr.contains(event.query) ||
                d.nameEn.toLowerCase().contains(event.query.toLowerCase()))
            .toList();
      },
      onSuccess: (results) => emit(DoctorSearchResults(results)),
      onError: (err) => emit(DoctorError(err.toString())),
    );
  }
}
