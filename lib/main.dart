import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'todo_model.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => TodoModel(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 07 - ToDo Provider',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const TodoPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var todoProvider = Provider.of<TodoModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('To-Do List - Provider')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Tambah tugas...',
              ),
              onChanged: (value) {
                // optional: debugging
                debugPrint('Ketik: $value');
              },
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                todoProvider.addTodo(_controller.text);
                _controller.clear();
              },
              child: const Text('Tambah'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Consumer<TodoModel>(
                builder: (context, provider, _) {
                  return ListView.builder(
                    itemCount: provider.todos.length,
                    itemBuilder: (context, index) {
                      return Card(
                        child: ListTile(title: Text(provider.todos[index])),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
