import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_text_styles.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/presentation/widget/custom_green_button.dart';

class AboutUsDialog extends StatelessWidget {
  const AboutUsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = S.of(context);

    final isArabic = Directionality.of(context) == TextDirection.rtl;
    final aboutText = isArabic
        ? """
عيادة هو تطبيق رعاية صحية ذكي يسهّل على المريض والطبيب إدارة كل ما يخص الرحلة العلاجية بسلاسة وأمان. يتيح للمريض حجز المواعيد، استعراض السجل الطبي كاملاً (التشخيصات، التحاليل، الأدوية)، ومتابعة الجرعات مع تذكيرات دقيقة، بالإضافة إلى مشاركة هويته الطبية بسرعة عبر رمز QR للوصول الفوري والآمن إلى ملفه. من جهة الطبيب، يوفّر زَكِر أدوات عملية لمسح رمز QR للمريض، استعراض بياناته فوراً، وإضافة التشخيصات والتحاليل وكتابة الوصفات الدوائية بشكل منظّم وسريع. التطبيق يدعم العربية والإنجليزية، ويوفّر نمطين للعرض (فاتح/داكن)، وإشعارات محلية للتذكير، مع تجربة استخدام عصرية وأداء موثوق. هدفنا خلق حل طبي رقمي واضح ومرن، يختصر الوقت، ويزيد الدقة، ويقرب المريض من طبيبه بخطوات بسيطة وواضحة.
"""
        : """
Clinic is a smart healthcare app that streamlines the entire care journey for patients and doctors with security and ease. Patients can book appointments, view a complete medical record (diagnoses, analyses, and medications), and track doses with precise reminders. They can also share their medical identity instantly and securely via QR for immediate access to their profile. For doctors, Clinic provides practical tools to scan the patient’s QR, view their data on the spot, and add diagnoses, analyses, and prescriptions in an organized and efficient way. The app supports Arabic and English, offers light/dark themes, local notifications, and a modern, reliable user experience. Our goal is to deliver a clear, flexible digital medical solution that saves time, improves accuracy, and brings patients closer to their doctors in simple, seamless steps.
""";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Center(
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.darkGreen.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              'assets/about_us.svg',
              width: 32.w,
              height: 32.h,
              colorFilter: ColorFilter.mode(
                AppColors.darkGreen,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
        Text(
          "${appLocalizations.aboutUs}:",
          style: AppTextStyles.language(context).copyWith(fontSize: 20.sp),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 260.h,
          child: SingleChildScrollView(
            child: Text(
              aboutText.trim(),
              textAlign: TextAlign.justify,
              style: AppTextStyles.language(context).copyWith(
                fontSize: 14.sp,
                height: 1.6,
              ),
            ),
          ),
        ),
        SizedBox(height: 16.h),
        CustomGreenButton(
          onTap: () => context.pop(),
          isLoading: false,
          buttonText: appLocalizations.ok,
        )
      ],
    );
  }
}
