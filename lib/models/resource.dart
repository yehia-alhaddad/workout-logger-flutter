class Resource {
  final String name;
  final String location;
  final String contact;
  final String resourceID;
  final String type;

  Resource({
    required this.name,
    required this.location,
    required this.contact,
    required this.resourceID,
    required this.type,
  });

  factory Resource.fromJson(Map<String, dynamic> json) {
    return Resource(
      name: json['name'],
      location: json['location'],
      contact: json['contact'],
      resourceID: json['resourceID'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'location': location,
      'contact': contact,
      'resourceID': resourceID,
      'type': type,
    };
  }
}
