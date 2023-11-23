class Received {
  String? id;
  String? received;
  String? fee;

  Received({this.id, this.received, this.fee});

  Received.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    received = json['received'];
    fee = json['fee'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['received'] = received;
    data['fee'] = fee;
    return data;
  }
}
