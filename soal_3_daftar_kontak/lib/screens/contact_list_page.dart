import 'package:flutter/material.dart';
import '../data/mock_contacts.dart';
import '../widgets/contact_list_tile.dart';

class ContactListPage extends StatelessWidget {
  const ContactListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Kontak')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
        itemCount: contactList.length,
        itemBuilder: (context, index) {
          final contact = contactList[index];
          return ContactListTile(contact: contact);
        },
      ),
    );
  }
}
