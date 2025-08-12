import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ActivityStaffRegister extends StatelessWidget {
  const ActivityStaffRegister({super.key});

  @override
  Widget build(BuildContext context) {
    final fromKey = GlobalKey<FormState>();
    TextEditingController firstName = TextEditingController();
    TextEditingController mobileNo = TextEditingController();
    TextEditingController address = TextEditingController();
    TextEditingController salaryStructure = TextEditingController();
    TextEditingController workShcedule = TextEditingController();
    TextEditingController emergencyContact = TextEditingController();
    TextEditingController datePicker=TextEditingController();

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://static.vecteezy.com/system/resources/previews/002/268/253/large_2x/blur-hotel-background-free-photo.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          //
          Center(
            child: Form(
              key: fromKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: firstName,
                          decoration: InputDecoration(
                            labelText: "Please enter Your Name",
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(),
                          ),
                          validator: (strName) {
                            if(strName?.isEmpty == true) {
                              return "Please enter Your Name";
                            }
                            return null; // no error
                          },
                          // validator: (firstName) {
                          //   if (firstName == null || firstName.isEmpty) {
                          //     return 'Name is required';
                          //   }
                          //   return null;
                          // },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: mobileNo,
                          keyboardType: TextInputType.phone,
                          validator: (mobileNo) {
                            if (mobileNo == null || mobileNo.isEmpty) {
                              return 'Please enter mobile number';
                            }
                            final RegExp mobileRegex = RegExp(r'^[6-9]\d{9}$');
                            if (!mobileRegex.hasMatch(mobileNo)) {
                              return 'Please enter a valid 10-digit mobile number';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: "Mobile Number",
                            prefixIcon: Icon(Icons.phone_android_outlined),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: address,
                          validator: (address) {
                            if (address == null || address.trim().isEmpty) {
                              return 'Address is required';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: "Address",
                            prefixIcon: Icon(Icons.location_on),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      // Expanded(
                      //   child: TextField(
                      //     controller: salaryStructure,
                      //     decoration: InputDecoration(
                      //       labelText: "Please enter Salary Structure",
                      //       prefixIcon: Icon(Icons.currency_rupee),
                      //       border: OutlineInputBorder(),
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),



                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: TextField(
                  //         controller: workShcedule,
                  //         decoration: InputDecoration(
                  //           labelText: "Please enter Work Schedule",
                  //           prefixIcon: Icon(Icons.watch),
                  //           border: OutlineInputBorder(),
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: emergencyContact,
                          validator: (emergencyContact) {
                            if (emergencyContact == null ||
                                emergencyContact.isEmpty) {
                              return 'Mobile number is required';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: "Please enter Your Mobile No",
                            prefixIcon: Icon(Icons.phone_android_outlined),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: datePicker,
                          readOnly: true,
                          decoration: InputDecoration(
                            labelText: "Joining Date",
                            prefixIcon: Icon(Icons.date_range),
                            border: OutlineInputBorder(),
                          ),
                          validator: (strDatePicker) {
                            if (strDatePicker?.isEmpty==true) {
                              return 'Enter joining date';
                            }
                            return null;
                          },
                          onTap: () {
                            Get.bottomSheet(
                              Container(
                                color: Colors.white,
                                height: 250,
                                child: CupertinoDatePicker(
                                  mode: CupertinoDatePickerMode.date,
                                  initialDateTime: DateTime.now(),
                                  onDateTimeChanged: (DateTime newDate) {
                                    datePicker.text =
                                        DateFormat('yyyy-MM-dd').format(newDate);
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24,),

                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        (fromKey.currentState?.validate() == true);
                        // Handle form submission
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text("Login"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
