import 'package:first_project_usama/core/constants/app_sizes.dart';
import 'package:first_project_usama/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import '../../core/service/preferences_manger.dart';
import '../../core/storage_key.dart';

class UserDetailsScreen extends StatefulWidget {
  UserDetailsScreen({super.key,required this.username,required this.motivationQuote});
  String? username;
  String? motivationQuote;
  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  late final TextEditingController userNameController;
  late final TextEditingController motivationQuoteController;
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController(text: widget.username);
    motivationQuoteController = TextEditingController(
      text: widget.motivationQuote,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('User Details')),
      body: Padding(
        padding:  EdgeInsets.all(AppSizes.ph16),
        child: Form(
          key: _key,
          child: Column(
            children: [
              CustomTextFormField(
                controller: userNameController,
                hintText: 'Abdelrhman Samy',
                title: 'User Name',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please Enter Your Task';
                  }
                  return null;
                },
              ),
              SizedBox(height: AppSizes.ph20),
              CustomTextFormField(
                controller: motivationQuoteController,
                hintText: 'One task at a time. One step closer.',
                title: 'Motivation Quote',
                maxLines: 5,
              ),
              Spacer(),
              ElevatedButton(
                onPressed: () async {
                  if (_key.currentState!.validate()) {

                    await PreferencesManger().setString(
                      StorageKey.username,
                      userNameController.value.text,
                    );
                    await PreferencesManger().setString(
                      'motivation_quote',
                      motivationQuoteController.value.text,
                    );

                    Navigator.pop(context, true);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff15B86C),
                  foregroundColor: Color(0xffFFFCFC),
                  fixedSize: Size(MediaQuery.of(context).size.width, AppSizes.h40),
                ),
                child: Text(
                  'Save Changes',
                  style: TextStyle(fontSize: AppSizes.sp14, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
