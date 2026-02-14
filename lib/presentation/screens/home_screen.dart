import 'package:flutter/material.dart';
import 'package:todolist/presentation/widgets/confirm_box.dart';
import 'package:todolist/presentation/widgets/dialog_box.dart';
import 'package:todolist/presentation/widgets/list_content.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();
  final _dateController = TextEditingController();
  final _descriptionController = TextEditingController();

  String selectedPriority = "Rendah";

  List toDolist = [];

  void createNewTask() {
    selectedPriority = "Rendah";

    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          dateController: _dateController,
          descriptionController: _descriptionController,
          selectedPriority: selectedPriority,
          onPriorityChanged: (value) {
            setState(() {
              selectedPriority = value;
            });
          },
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  void saveNewTask() {
    setState(() {
      toDolist.add([
        _controller.text,
        false,
        "Belum",
        _dateController.text,
        selectedPriority,
        _descriptionController.text
      ]);

      _controller.clear();
      _dateController.clear();
      _descriptionController.clear();
    });

    Navigator.of(context).pop();
  }

  void editItem(int index) {
    setState(() {
      toDolist[index][0] = _controller.text;
      toDolist[index][3] = _dateController.text;
      toDolist[index][4] = selectedPriority;
      toDolist[index][5] = _descriptionController.text;

      _controller.clear();
      _dateController.clear();
      _descriptionController.clear();
    });

    Navigator.of(context).pop();
  }

  void editTask(int index) {
    _controller.text = toDolist[index][0];
    _dateController.text = toDolist[index][3];
    selectedPriority = toDolist[index][4];
    _descriptionController.text = toDolist[index][5];

    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          dateController: _dateController,
          descriptionController: _descriptionController,
          selectedPriority: selectedPriority,
          onPriorityChanged: (value) {
            setState(() {
              selectedPriority = value;
            });
          },
          onSave: () => editItem(index),
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  void deleteItem(int index) {
    setState(() {
      toDolist.removeAt(index);
    });
    Navigator.of(context).pop();
  }

  void deleteTask(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return ConfirmBox(
          onConfirm: () => deleteItem(index),
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  
  void confirmDoneTask(int index) {
    String taskDateString = toDolist[index][3];

    List<String> parts = taskDateString.split("-");

    DateTime taskDate = DateTime(
      int.parse(parts[2]), 
      int.parse(parts[1]), 
      int.parse(parts[0]), 
    );

    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);

    if (taskDate.isAfter(today)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              "Tugas belum bisa diselesaikan karena belum tanggal hari ini"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return ConfirmDone(
          isDone: toDolist[index][1],
          onCancel: () => Navigator.of(context).pop(),
          onConfirm: () {
            setState(() {
              toDolist[index][1] = !toDolist[index][1];
              toDolist[index][2] =
                  toDolist[index][1] ? "Selesai" : "Belum";
            });
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color.fromARGB(255, 134, 192, 240),
      appBar: AppBar(
        title: const Text("TodoList"),
        backgroundColor:
            const Color.fromARGB(255, 70, 167, 247),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: toDolist.length,
        itemBuilder: (context, index) {
          return ListContent(
            taskName: toDolist[index][0],
            taskCompleted: toDolist[index][1],
            taskStatus: toDolist[index][2],
            taskDate: toDolist[index][3],
            taskPriority: toDolist[index][4],
            taskDescription: toDolist[index][5],
            onChange: (value) {},
            onEdit: () => editTask(index),
            onDelete: () => deleteTask(index),
            isDone: () => confirmDoneTask(index),
          );
        },
      ),
    );
  }
}
