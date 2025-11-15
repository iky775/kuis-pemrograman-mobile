enum ContactStatus { online, offline, away }

class Contact {
  final String name;
  final String phoneNumber;
  final ContactStatus status;

  Contact({
    required this.name,
    required this.phoneNumber,
    required this.status,
  });
}
