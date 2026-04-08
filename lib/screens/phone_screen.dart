import 'package:application/screens/otp_verification_screen.dart';
import 'package:application/theme.dart';
import 'package:application/widgets/input_field.dart';
import 'package:application/widgets/primary_button.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';

class PhoneScreen extends StatefulWidget {
  const PhoneScreen({super.key});

  @override
  State<PhoneScreen> createState() => _PhoneScreenState();
}

class _PhoneScreenState extends State<PhoneScreen> {
  TextEditingController phoneController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 48, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Enter Your Phone \nNumber",
                    style: heading2.copyWith(color: textBlack),
                  ),
                  SizedBox(height: 20),
                  Image.asset('assets/images/accent.png', width: 99, height: 4),
                  SizedBox(height: 48),

                  Row(
                    children: [
                      const CountryCodePicker(
                        headerText: "Choix du pays",
                        // searchDecoration: InputDecoration(
                        //   prefixIcon: Icon(Icons.search),
                        //   hintText: 'Search',
                        //   hintStyle: TextStyle(color: Colors.grey),
                        //   border: OutlineInputBorder(
                        //     borderRadius: BorderRadius.all(Radius.circular(8)),
                        //   ),
                        // ),
                        searchStyle: TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                        ),
                        onChanged: print,
                        // Initial selection and favorite can be one of code ('IT') OR dial_code('+39')
                        initialSelection: 'TG',
                        favorite: ['+228', '+229'],
                        // optional. Shows only country name and flag
                        showCountryOnly: false,
                        flagWidth: 12,

                        // optional. Shows only country name and flag when popup is closed.
                        showOnlyCountryWhenClosed: false,
                        // optional. aligns the flag and the Text left
                        alignLeft: false,
                      ),
                      Expanded(
                        child: SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.64,
                          child: InputField(
                            obscureText: false,

                            hintText: 'Phone Number',
                            suffixIcon: SizedBox(),
                            controller: phoneController,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                  CustomPrimaryButton(
                    buttonColor: primaryBlue,
                    textValue: 'Send Code',
                    textColor: Colors.white,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OtpVerificationScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
