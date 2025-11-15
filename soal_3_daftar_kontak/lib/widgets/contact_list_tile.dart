import 'package:flutter/material.dart';
import '../models/contact_model.dart';

class ContactListTile extends StatelessWidget {
  final Contact contact;
  const ContactListTile({super.key, required this.contact});

  Color _getStatusColor(ContactStatus status) {
    switch (status) {
      case ContactStatus.online:
        return Colors.green;
      case ContactStatus.offline:
        return Colors.grey;
      case ContactStatus.away:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final Color iconCallColor = isDarkMode
        ? Colors.white70
        : Theme.of(context).primaryColor;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          vertical: 8.0,
          horizontal: 16.0,
        ),

        leading: Stack(
          clipBehavior: Clip.none,
          children: [
            const CircleAvatar(radius: 25, child: Icon(Icons.person)),
            Positioned(
              bottom: -2,
              right: -2,
              child: Container(
                width: 15,
                height: 15,
                decoration: BoxDecoration(
                  color: _getStatusColor(contact.status),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).cardColor,
                    width: 2,
                  ),
                ),
              ),
            ),
          ],
        ),

        title: Text(
          contact.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text(contact.phoneNumber),

        trailing: IconButton(
          icon: Icon(Icons.call, color: iconCallColor),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Memanggil ${contact.name}...'),
                duration: const Duration(seconds: 2),
              ),
            );
          },
        ),
      ),
    );
  }
}
