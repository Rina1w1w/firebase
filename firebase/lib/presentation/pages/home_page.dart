import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../data/datasources/note_remote_datasource.dart';
import '../../data/repositories/note_repository_impl.dart';
import '../../domain/usecases/add_note.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final dataSource =
        NoteRemoteDataSource(FirebaseFirestore.instance);

    final repository = NoteRepositoryImpl(dataSource);

    final addNote = AddNote(repository);

    return Scaffold(
      appBar: AppBar(title: Text("Notes App")),
      body: Column(
        children: [
          TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: "Enter note",
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              await addNote(controller.text);
              controller.clear();
            },
            child: Text("Add"),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: dataSource.getNotes(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }

                final notes = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: notes.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(notes[index]['text']),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}