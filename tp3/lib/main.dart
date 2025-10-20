import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Contrôleurs pour récupérer les valeurs des champs
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Clé pour le formulaire
  final _formKey = GlobalKey<FormState>();

  // Fonction de validation
  void _validateFields(BuildContext context) {
    final validSnackBar = SnackBar(
      content: const Text(
        'Your fields are correct',
        style: TextStyle(fontSize: 16.0),
      ),
      action: SnackBarAction(
        label: "OK",
        onPressed: () {},
      ),
      backgroundColor: Colors.green,
    );

    final invalidSnackBar = SnackBar(
      content: const Text(
        'Your fields are not correct',
        style: TextStyle(fontSize: 16.0),
      ),
      action: SnackBarAction(
        label: "Not Valid!",
        textColor: Colors.white,
        onPressed: () {},
      ),
      backgroundColor: Colors.red,
    );

    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(validSnackBar);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(invalidSnackBar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text("Forms"),
        ),
        body: Center(
          child: Card(
            elevation: 8.0,
            child: Container(
              height: 380.0,
              width: 320.0,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Champ Nom
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          hintText: "Your name...",
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your name...";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12.0),

                      // Champ Email
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          hintText: "Your email...",
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty || !value.contains("@")) {
                            return "Please enter a valid email address!";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12.0),

                      // Champ Mot de passe
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          hintText: "Your password...",
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty || value.length < 6) {
                            return "Please enter a stronger password (min 6 chars)";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20.0),

                      // Bouton Validate
                      InkWell(
                        onTap: () => _validateFields(context),
                        child: Container(
                          height: 50.0,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              "Validate",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.0,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
