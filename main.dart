import 'package:flutter/material.dart';

// The main function is the entry point of the app
void main() {
  runApp(const TodoApp());
}

// StatelessWidget for the root of the application
class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Simple Todo List',
      // Define a custom theme here if needed
      home: TodoListScreen(),
    );
  }
}

// StatefulWidget to manage the list of tasks (the application state)
class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  // 1. Storage for the to-do list items
  final List<String> _todos = <String>[];

  // 2. Controller for the text input field
  final TextEditingController _textFieldController = TextEditingController();

  // Function to add a new task to the list
  void _addTodoItem(String name) {
    // Only add if the text is not empty
    if (name.isNotEmpty) {
      setState(() {
        _todos.add(name);
      });
      _textFieldController.clear(); // Clear the input field
    }
  }

  // Function to show the dialog for adding a new task
  Future<void> _displayDialog() async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add a new task'),
          content: TextField(
            controller: _textFieldController,
            decoration: const InputDecoration(hintText: 'Enter task here'),
          ),
          actions: <Widget>[
            // The "CANCEL" button closes the dialog
            TextButton(
              child: const Text('CANCEL'),
              onPressed: () {
                Navigator.of(context).pop();
                _textFieldController.clear(); // Clear on cancel
              },
            ),
            // The "ADD" button calls the _addTodoItem function
            TextButton(
              child: const Text('ADD'),
              onPressed: () {
                _addTodoItem(_textFieldController.text);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do List'),
        backgroundColor: Colors.blueAccent,
      ),
      // Use ListView.builder to efficiently display a large list
      body: ListView.builder(
        itemCount: _todos.length,
        itemBuilder: (context, index) {
          // Display each task in a ListTile
          return ListTile(
            title: Text(_todos[index]),
          );
        },
      ),
      // Floating action button to open the add task dialog
      floatingActionButton: FloatingActionButton(
        onPressed: _displayDialog,
        tooltip: 'Add Item',
        child: const Icon(Icons.add),
      ),
    );
  }
}
