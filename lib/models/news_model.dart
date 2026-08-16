import 'dart:convert';

ReqResListado reqResListadoFromJson(String str) =>
    ReqResListado.fromJson(json.decode(str));

String reqResListadoToJson(ReqResListado data) => json.encode(data.toJson());

class ReqResListado {
  String status;
  int totalResults;
  List<Article> articles;

  ReqResListado({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  factory ReqResListado.fromJson(Map<String, dynamic> json) => ReqResListado(
    status: json["status"],
    totalResults: json["totalResults"],
    articles: List<Article>.from(
      json["articles"].map((x) => Article.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "totalResults": totalResults,
    "articles": List<dynamic>.from(articles.map((x) => x.toJson())),
  };
}

class Article {
  Source? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  DateTime? publishedAt;
  String? content;

  Article({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) => Article(
    source: Source.fromJson(json["source"]),
    author: json["author"],
    title: json["title"],
    description: json["description"],
    url: json["url"],
    urlToImage: json["urlToImage"],
    publishedAt: DateTime.parse(json["publishedAt"]),
    content: json["content"],
  );

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    if (source != null) data["source"] = source!.toJson();
    data["author"] = author;
    data["title"] = title;
    data["description"] = description;
    data["url"] = url;
    data["urlToImage"] = urlToImage;
    data["publishedAt"] = publishedAt;
    data["content"] = content;
    return data;
  }
}

class Source {
  String? id;
  String name;

  Source({this.id, required this.name});

  factory Source.fromJson(Map<String, dynamic> json) =>
      Source(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}
