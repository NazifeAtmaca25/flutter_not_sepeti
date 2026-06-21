class Note {
  int? notId;
  int categoryId;
  String notTitle;
  String notContents;
  String notDate;
  int notPriority;

  Note(
    this.categoryId,
    this.notTitle,
    this.notContents,
    this.notDate,
    this.notPriority,
  ); //notları db kaydederken kullan

  Note.withId(
    this.notId,
    this.categoryId,
    this.notTitle,
    this.notContents,
    this.notDate,
    this.notPriority,
  ); //notları dbden okurken kullan

  Map<String, dynamic> toMap() {
    var map = <String, dynamic>{};
    map["notId"] = notId;
    map["categoryId"] = categoryId;
    map["notTitle"] = notTitle;
    map["notContents"] = notContents;
    map["notDate"] = notDate;
    map["notPriority"] = notPriority;
    return map;
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note.withId(
      map["notId"],
      map["categoryId"],
      map["notTitle"],
      map["notContents"],
      map["notDate"],
      map["notPriority"],
    );
  }

  @override
  String toString() {
    return 'Note{notId: $notId, categoryId: $categoryId, notTitle: $notTitle, notContents: $notContents, notDate: $notDate, notPriority: $notPriority}';
  }
}
