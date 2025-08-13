class EventRegistration {
  final String eventId;
  final String userId;
  final String userName;
  final String userEmail;

  EventRegistration({
    required this.eventId,
    required this.userId,
    required this.userName,
    required this.userEmail,
  });

  Map<String, dynamic> toMap() => {
    'eventId': eventId,
    'userId': userId,
    'userName': userName,
    'userEmail': userEmail,
  };

  factory EventRegistration.fromMap(Map<String, dynamic> data) =>
      EventRegistration(
        eventId: data['eventId'],
        userId: data['userId'],
        userName: data['userName'],
        userEmail: data['userEmail'],
      );
}
