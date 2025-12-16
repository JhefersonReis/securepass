class PasswordItem {
  String id;
  String name;
  String password;
  String? username;
  String? url;
  String? note;

  PasswordItem({
    required this.id,
    required this.name,
    required this.password,
    this.username,
    this.url,
    this.note,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'password': password,
    'username': username,
    'url': url,
    'note': note,
  };

  factory PasswordItem.fromJson(Map<String, dynamic> json) => PasswordItem(
    id: json['id'],
    name: json['name'],
    password: json['password'],
    username: json['username'],
    url: json['url'],
    note: json['note'],
  );
}

class PasswordGroup {
  String id;
  String name;
  List<PasswordItem> items;

  PasswordGroup({
    required this.id,
    required this.name,
    required this.items,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'items': items.map((e) => e.toJson()).toList(),
  };

  factory PasswordGroup.fromJson(Map<String, dynamic> json) => PasswordGroup(
    id: json['id'],
    name: json['name'],
    items: (json['items'] as List).map((e) => PasswordItem.fromJson(e)).toList(),
  );
}
