import 'package:first_project_usama/core/constants/app_sizes.dart';
import 'package:first_project_usama/core/storage_key.dart';
import 'package:first_project_usama/core/widgets/custom_svg_picture.dart';
import 'package:first_project_usama/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import '../../core/service/preferences_manger.dart';
import '../navigation/main_screens.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  late TextEditingController controller = TextEditingController();
  final GlobalKey<FormState> Key = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: Form(
          key: Key,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image(
                      image: AssetImage('assets/Vector.png'),
                      height: AppSizes.h42,
                      width: AppSizes.w42,
                    ),
                    SizedBox(width: AppSizes.w8),
                    Text('Tasky', style: theme.textTheme.displayMedium),
                  ],
                ),
                SizedBox(height: AppSizes.ph100),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Welcome To Tasky',
                      style: theme.textTheme.displaySmall,
                    ),
                    SizedBox(width: AppSizes.w8),
                    CustomSvgPicture.withoutColor(
                      path: "assets/waving-hand.svg",
                    ),
                  ],
                ),
                SizedBox(height: AppSizes.h8),
                Text(
                  'Your productivity journey starts here.',
                  style: theme.textTheme.displaySmall!.copyWith(
                    fontSize: AppSizes.sp16,
                  ),
                ),
                SizedBox(height: AppSizes.h30),
                CustomSvgPicture.withoutColor(path: "assets/pana.svg",width: AppSizes.w200,height: AppSizes.h200,),

                SizedBox(height: AppSizes.h24),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.pw16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: AppSizes.h8),
                      CustomTextFormField(
                        controller: controller,
                        hintText: 'e.g. Sarah Khalid',
                        title: 'Full Name',
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please Enter Your Full Name';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: AppSizes.h24),
                      ElevatedButton(
                        onPressed: () async {
                          if (Key.currentState?.validate() ?? false) {
                            PreferencesManger().setString(
                              StorageKey.username,
                              controller.value.text,
                            );
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return MainScreens();
                                },
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff15B86C),
                          foregroundColor: Color(0xffFFFCFC),
                          fixedSize: Size(size.width, AppSizes.h40),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),

                        child: Text(
                          'Let’s Get Started',
                          style: TextStyle(
                            fontSize: AppSizes.sp16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
