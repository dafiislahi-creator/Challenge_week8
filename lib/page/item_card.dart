
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ItemCard extends StatelessWidget {
  final String desc_task;
  final String date_create;
  final String due_date;
  final String priority;
  final String documentId;

  const ItemCard(
    this.desc_task,
    this.date_create,
    this.due_date,
    this.priority,
    this.documentId, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    CollectionReference mahasiswa = firestore.collection('todo');

    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 10,
      ),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: const Color(0xFF6F35A5),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Menampilkan informasi tugas
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: screenWidth * 0.5,
                  child: Text(
                    desc_task,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
                Text(
                  'Date Create: $date_create',
                  style: const TextStyle(fontSize: 14),
                ),
                Text(
                  'Due Date: $due_date',
                  style: const TextStyle(fontSize: 14),
                ),
                Text(
                  'Priority: $priority',
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),

          // Tombol Edit dan Delete
          Row(
            children: [
              // Tombol Edit
              SizedBox(
                height: 40,
                width: screenWidth * 0.12,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6F35A5),
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      'update_mhs',
                      arguments: {
                        'desc_task': desc_task,
                        'date_create': date_create,
                        'due_date': due_date,
                        'priority': priority,
                        'documentId': documentId,
                      },
                    );
                  },
                  child: const Icon(
                    Icons.edit,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              // Tombol Delete
              SizedBox(
                height: 40,
                width: screenWidth * 0.12,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6F35A5),
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('Warning'),
                          content: const Text(
                            'Remove this data?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text('CANCEL'),
                            ),
                            TextButton(
                              onPressed: () async {
                                await mahasiswa
                                    .doc(documentId)
                                    .delete();

                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                }
                              },
                              child: const Text('REMOVE'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: const Icon(
                    Icons.delete,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
