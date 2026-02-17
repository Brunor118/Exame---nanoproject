import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://YOUR_PROJECT.supabase.co',
    anonKey: 'YOUR_ANON_KEY',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: LoginScreen());
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();

  Future login() async {
    await Supabase.instance.client.auth.signInWithPassword(
      email: email.text,
      password: password.text,
    );
    Navigator.push(context, MaterialPageRoute(builder: (_) => const RecipesScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Column(children: [
        TextField(controller: email, decoration: const InputDecoration(labelText: "Email")),
        TextField(controller: password, decoration: const InputDecoration(labelText: "Password")),
        ElevatedButton(onPressed: login, child: const Text("Login"))
      ]),
    );
  }
}

class RecipesScreen extends StatefulWidget {
  const RecipesScreen({super.key});
  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  List recipes = [];
  @override
  void initState() {
    super.initState();
    loadRecipes();
  }
  Future loadRecipes() async {
    final data = await Supabase.instance.client.from("receitas").select();
    setState(() => recipes = data);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Receitas")),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (_, i) => ListTile(
          title: Text(recipes[i]["nome"]),
          subtitle: Text(recipes[i]["categoria"]),
        ),
      ),
    );
  }
}
