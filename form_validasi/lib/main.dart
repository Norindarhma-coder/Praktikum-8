import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Form Validasi',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const FormValidasi(),
    );
  }
}

class FormValidasi extends StatefulWidget {
  const FormValidasi({super.key});

  @override
  State<FormValidasi> createState() => _FormValidasiState();
}

class _FormValidasiState extends State<FormValidasi> {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final hpController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String? role;

  void validateInput() {

    FormState? form = formKey.currentState;

    if (form!.validate()) {

      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Data Input"),
            content: Text(
              "Username : ${usernameController.text}\n"
              "Email : ${emailController.text}\n"
              "Nomor HP : ${hpController.text}\n"
              "Password : ${passwordController.text}\n"
              "Role : $role",
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("OK"),
              )
            ],
          );
        },
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Semua data valid"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Form Registrasi"),
      ),

      body: Container(
        padding: const EdgeInsets.all(15.0),

        child: Form(
          key: formKey,

          child: ListView(

            children: [

              // USERNAME
              TextFormField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: "Username",
                  hintText: "Masukkan Username",
                  icon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),

                validator: (String? value) {

                  if (value == null || value.isEmpty) {
                    return "Username tidak boleh kosong";
                  }

                  if (value.length < 4 || value.length > 25) {
                    return "Username minimal 4 dan maksimal 25 karakter";
                  }

                  if (RegExp(r'[0-9]').hasMatch(value)) {
                    return "Username tidak boleh mengandung angka";
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 15.0,
              ),

              // EMAIL
              TextFormField(
                controller: emailController,

                decoration: const InputDecoration(
                  labelText: "Email",
                  hintText: "Masukkan Email",
                  icon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),

                keyboardType: TextInputType.emailAddress,

                validator: (String? value) {

                  if (value == null || value.isEmpty) {
                    return "Email tidak boleh kosong";
                  }

                  if (!value.contains("@")) {
                    return "Email harus mengandung simbol @";
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 15.0,
              ),

              // NOMOR HP
              TextFormField(
                controller: hpController,

                decoration: const InputDecoration(
                  labelText: "Nomor HP",
                  hintText: "Masukkan Nomor HP",
                  icon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),

                keyboardType: TextInputType.number,

                validator: (String? value) {

                  if (value == null || value.isEmpty) {
                    return "Nomor HP tidak boleh kosong";
                  }

                  if (value.length < 10 || value.length > 12) {
                    return "Nomor HP harus 10 sampai 12 digit";
                  }

                  if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                    return "Nomor HP harus berupa angka";
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 15.0,
              ),

              // PASSWORD
              TextFormField(
                controller: passwordController,

                decoration: const InputDecoration(
                  labelText: "Password",
                  hintText: "Masukkan Password",
                  icon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),

                obscureText: true,

                validator: (String? value) {

                  if (value == null || value.isEmpty) {
                    return "Password tidak boleh kosong";
                  }

                  if (value.length < 4 || value.length > 25) {
                    return "Password minimal 4 dan maksimal 25 karakter";
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 15.0,
              ),

              // CONFIRM PASSWORD
              TextFormField(
                controller: confirmPasswordController,

                decoration: const InputDecoration(
                  labelText: "Confirm Password",
                  hintText: "Masukkan Confirm Password",
                  icon: Icon(Icons.lock_outline),
                  border: OutlineInputBorder(),
                ),

                obscureText: true,

                validator: (String? value) {

                  if (value == null || value.isEmpty) {
                    return "Confirm Password tidak boleh kosong";
                  }

                  if (value != passwordController.text) {
                    return "Password tidak sama";
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 15.0,
              ),

              // ROLE
              DropdownButtonFormField<String>(

                decoration: const InputDecoration(
                  labelText: "Role",
                  icon: Icon(Icons.admin_panel_settings),
                  border: OutlineInputBorder(),
                ),

                value: role,

                items: const [

                  DropdownMenuItem(
                    value: "User",
                    child: Text("User"),
                  ),

                  DropdownMenuItem(
                    value: "Admin",
                    child: Text("Admin"),
                  ),

                ],

                onChanged: (String? value) {
                  setState(() {
                    role = value;
                  });
                },

                validator: (value) {

                  if (value == null) {
                    return "Role harus dipilih";
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 25.0,
              ),

              ElevatedButton(
                onPressed: validateInput,
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}