import 'package:flutter/material.dart';

class DialogBox extends StatefulWidget {
  final TextEditingController controller;
  final TextEditingController dateController;
  final TextEditingController descriptionController; 
  final String selectedPriority;
  final Function(String) onPriorityChanged;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const DialogBox({
    super.key,
    required this.controller,
    required this.dateController,
    required this.descriptionController, 
    required this.selectedPriority,
    required this.onPriorityChanged,
    required this.onSave,
    required this.onCancel,
  });

  @override
  State<DialogBox> createState() => _DialogBoxState();
}

class _DialogBoxState extends State<DialogBox> {
  final _formKey = GlobalKey<FormState>();

  Future<void> _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        widget.dateController.text =
            "${picked.day.toString().padLeft(2, '0')}-"
            "${picked.month.toString().padLeft(2, '0')}-"
            "${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        width:double.maxFinite,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                
                TextFormField(
                  controller: widget.controller,
                  decoration: const InputDecoration(
                    labelText: "Nama Tugas",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Tidak boleh kosong";
                    }
                    return null;
                  },
                ),
        
                const SizedBox(height: 10),
        
                
                ConstrainedBox(
                  constraints: const BoxConstraints(
                   
                  ),
                  child: TextFormField(
                    controller: widget.descriptionController,
                    keyboardType: TextInputType.multiline,
                    minLines: 3,
                    maxLines: null, 
                    decoration: const InputDecoration(
                      labelText: "Deskripsi",
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Deskripsi tidak boleh kosong";
                      }
                      return null;
                    },
                  ),
                ),
        
                const SizedBox(height: 10),
        
               
                TextFormField(
                  controller: widget.dateController,
                  readOnly: true,
                  onTap: _selectDate,
                  decoration: const InputDecoration(
                    labelText: "Pilih Tanggal",
                    suffixIcon: Icon(Icons.calendar_today),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Tanggal wajib dipilih";
                    }
                    return null;
                  },
                ),
        
                const SizedBox(height: 10),
        
               
                DropdownButtonFormField<String>(
                  value: widget.selectedPriority,
                  items: ["Rendah", "Sedang", "Tinggi"]
                      .map(
                        (priority) => DropdownMenuItem(
                          value: priority,
                          child: Text(priority),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    widget.onPriorityChanged(value!);
                  },
                  decoration: const InputDecoration(
                    labelText: "Prioritas",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              widget.onSave();
            }
          },
          child: const Text("Simpan"),
        ),
        ElevatedButton(
          onPressed: widget.onCancel,
          child: const Text("Batal"),
        ),
      ],
    );
  }
}
