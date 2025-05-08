class SpecialityModel {
  final String id;
  final String nameAr;
  final String nameEn;
  final String iconUrl;
  bool isSelected = false;

  SpecialityModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.iconUrl,
  });

  void toggle(){
    if(isSelected){
      isSelected = false;
    }else{
      isSelected = true;
    }
  }
}
