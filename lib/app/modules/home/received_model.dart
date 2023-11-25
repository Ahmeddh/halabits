class Received {
  String? id;
  String? received;
  String? fee;
  String? confirmationTime;

  Received({this.id, this.received, this.fee, this.confirmationTime});

  Received.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    received = json['received'];
    fee = json['fee'];
    confirmationTime = json['confirmationTime'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['received'] = received;
    data['fee'] = fee;
    data['confirmationTime'] = confirmationTime;
    return data;
  }
}
