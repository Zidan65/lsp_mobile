import 'package:flutter/material.dart';

class ListContent extends StatelessWidget {
  final String taskName;
  final String taskDescription; 
  final String taskStatus;
  final String taskDate;
  final String taskPriority;
  final bool taskCompleted;
  Function(bool?)? onChange;
  VoidCallback onEdit;
  VoidCallback onDelete;
  VoidCallback isDone;

  ListContent({
    super.key,
    required this.taskName,
    required this.taskDescription, 
    required this.taskStatus,
    required this.taskDate,
    required this.taskPriority,
    required this.taskCompleted,
    required this.onChange,
    required this.onEdit,
    required this.onDelete,
    required this.isDone,
  });

  Color getPriorityColor() {
    switch (taskPriority) {
      case "Tinggi":
        return Colors.red;
      case "Sedang":
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    taskName,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      decoration: taskCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),

                  const SizedBox(height: 5),

                  
                  Text(
                    taskDescription,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    taskStatus,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color:
                          taskCompleted ? Colors.green : Colors.red,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color:
                          getPriorityColor().withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      "Prioritas: $taskPriority",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: getPriorityColor(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    taskDate,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            Column(
              children: [
                IconButton(
                  onPressed: isDone,
                  icon: const Icon(Icons.check_circle,
                      color: Colors.green),
                ),
                const Text(
                  'Status',
                  style: TextStyle(
                      color: Colors.green, fontSize: 12),
                ),
              ],
            ),
            if (!taskCompleted)
              Column(
                children: [
                  IconButton(
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit,
                        color: Colors.blue),
                  ),
                  const Text(
                    'Edit',
                    style: TextStyle(
                        color: Colors.blue, fontSize: 12),
                  ),
                ],
              ),
              if (taskCompleted)
            Column(
              children: [
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete,
                      color: Colors.red),
                ),
                const Text(
                  'Hapus',
                  style: TextStyle(
                      color: Colors.red, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
