import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  //Function proses login ke API
  Future<void> cekLogin() async {
    // Rubah Kondisi
    setState(() {
      isLoading = true;
    });

    //Proses request ke API
    Map<String, dynamic> dataUser = {
      "username":usernameController.text,
      "password":passwordController.text,
    };
    var uri = Uri.parse("https://fakestoreapi.com/auth/login");
    try {
      var respon = await http.post(uri, body: dataUser);
      if(respon.statusCode == 201){
        Navigator.pushReplacementNamed(context, "/product");
        
      }else{
        throw Exception("Username dan password salah");
      }
    } catch (e) {
      // munculkan snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()))
      );
    }finally{
      setState(() {
        isLoading = false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "SELAMAT DATANG",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 50),

              TextFormField(
                controller: usernameController,
                decoration: InputDecoration(
                  hintText: "Masukkan Username",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 20),

              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Masukkan Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: isLoading ? null :cekLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: isLoading ? CircularProgressIndicator(
                    color: Colors.white,
                  ) : Text("Masuk"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
