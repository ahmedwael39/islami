class Radio {
  int id;
  String name;
  String url;
  String recentDate;

  Radio({
    required this.id,
    required this.name,
    required this.url,
    required this.recentDate,
  });

  factory Radio.fromJson(Map<String, dynamic> json) => Radio(
    id: json['id'] as int,
    name: json['name'] as String,
    url: json['url'] as String,
    recentDate: json['recent_date'] as String,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'url': url,
    'recent_date': recentDate,
  };
}
