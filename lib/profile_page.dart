import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String name = "Sangeeth";
  String email = "sangeeth@mediaasia.lk";
  String permanentAddress = "123, Main Street, Kandy";
  String nic = "987654321V";
  String passportNumber = "N1234567";
  String drivingLicense = "B1234567";
  String gender = "Male";
  String civilStatus = "Single";
  String education = "Bachelor's Degree";
  String taxId = "TAX987654";
  String mobile = "0712345678";

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController nicController = TextEditingController();
  TextEditingController passportController = TextEditingController();
  TextEditingController licenseController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController civilStatusController = TextEditingController();
  TextEditingController educationController = TextEditingController();
  TextEditingController taxIdController = TextEditingController();
  TextEditingController mobileController = TextEditingController();

  void editProfile() {
    nameController.text = name;
    emailController.text = email;
    addressController.text = permanentAddress;
    nicController.text = nic;
    passportController.text = passportNumber;
    licenseController.text = drivingLicense;
    genderController.text = gender;
    civilStatusController.text = civilStatus;
    educationController.text = education;
    taxIdController.text = taxId;
    mobileController.text = mobile;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Text("Edit Profile",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                textField(nameController, "Full Name"),
                textField(emailController, "Email"),
                textField(addressController, "Permanent Address"),
                textField(nicController, "NIC Number"),
                textField(passportController, "Passport Number"),
                textField(licenseController, "Driving License Number"),
                textField(genderController, "Gender"),
                textField(civilStatusController, "Civil Status"),
                textField(educationController, "Educational Qualifications"),
                textField(taxIdController, "Tax ID"),
                textField(mobileController, "Mobile Number"),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel", style: TextStyle(color: Colors.red)),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  name = nameController.text;
                  email = emailController.text;
                  permanentAddress = addressController.text;
                  nic = nicController.text;
                  passportNumber = passportController.text;
                  drivingLicense = licenseController.text;
                  gender = genderController.text;
                  civilStatus = civilStatusController.text;
                  education = educationController.text;
                  taxId = taxIdController.text;
                  mobile = mobileController.text;
                });
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }

  int calculateCompletion() {
    List<String> fields = [
      name,
      email,
      permanentAddress,
      nic,
      passportNumber,
      drivingLicense,
      gender,
      civilStatus,
      education,
      taxId,
      mobile,
    ];
    int filledFields = fields.where((field) => field.isNotEmpty).length;
    return ((filledFields / fields.length) * 100).toInt();
  }

  @override
  Widget build(BuildContext context) {
    int profileCompletion = calculateCompletion();

    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black87, Colors.red],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              elevation: 10,
              color: Colors.white,
              child: Padding(
                padding: EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.grey.shade300,
                      child: Icon(Icons.person,
                          size: 50, color: Colors.grey.shade700),
                    ),
                    SizedBox(height: 10),
                    Text("Profile Completion: $profileCompletion%",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    LinearProgressIndicator(
                      value: profileCompletion / 100,
                      color: Colors.red,
                      backgroundColor: Colors.grey.shade300,
                      minHeight: 8,
                    ),
                    SizedBox(height: 20),
                    profileDetail("Full Name", name),
                    profileDetail("Email", email),
                    profileDetail("Permanent Address", permanentAddress),
                    profileDetail("NIC Number", nic),
                    profileDetail("Passport Number", passportNumber),
                    profileDetail("Driving License", drivingLicense),
                    profileDetail("Gender", gender),
                    profileDetail("Civil Status", civilStatus),
                    profileDetail("Educational Qualifications", education),
                    profileDetail("Tax ID", taxId),
                    profileDetail("Mobile Number", mobile),
                    SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: editProfile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        padding: EdgeInsets.symmetric(vertical: 15),
                        minimumSize: Size(double.infinity, 50),
                        elevation: 5,
                      ),
                      child:
                          Text("Edit Profile", style: TextStyle(fontSize: 18)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget profileDetail(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Text(title,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54)),
          ),
          Expanded(
            flex: 5,
            child: Text(value,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
          ),
        ],
      ),
    );
  }

  Widget textField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.red),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
