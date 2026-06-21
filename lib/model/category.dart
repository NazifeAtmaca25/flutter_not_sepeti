class Categories {
  int? categoryId;
  String categoryName;

  Categories(this.categoryName); //verileri db yazarken

  Categories.withId(this.categoryId, this.categoryName); //verileri okurken

  Map<String, dynamic> toMap() {
    var map = <String, dynamic>{};
    map["categoryId"] = categoryId;
    map["categoryName"] = categoryName;

    return map;
  }

  factory Categories.fromMap(Map<String, dynamic> map) {
    return Categories.withId(map["categoryId"], map["categoryName"]);
  }

  @override
  String toString() {
    return 'Category{categoryId: $categoryId, categoryName: $categoryName}';
  }
}
