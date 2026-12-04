import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:latihan_8/page/item_card.dart';

late User loggedinUser;

class DataMhs extends StatefulWidget {
  @override
  _DataMhs createState() => _DataMhs();
}

class _DataMhs extends State<DataMhs> {
  final _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    FirebaseFirestore firestore =
        FirebaseFirestore.instance;

    CollectionReference mahasiswa =
        firestore.collection('todo');

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamed(
              context,
              'home_screen',
            );
          },
        ),
        title: Text('To-Do-List'),
        backgroundColor: Color(0xFF6F35A5),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListView(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  children: [
                    StreamBuilder(
                      stream: mahasiswa.snapshots(),
                      builder: (_, snapshot) {
                        if (snapshot.hasData) {
                          return Column(
                            children: snapshot.data!.docs
                                .map(
                                  (e) => ItemCard(
                                    (e.data() as dynamic)['desc_task'] ?? 'N/A',
                                    (e.data() as dynamic)['date_create'] ?? 'N/A',
                                    (e.data() as dynamic)['due_date'] ?? 'N/A',
                                    (e.data() as dynamic)['priority'] ?? 'N/A',
                                    e.id,
                                  ),
                                )
                                .toList() as List<Widget>,
                          );
                        } else {
                          return Text('Loading');
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}