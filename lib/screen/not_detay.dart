import 'package:flutter/material.dart';
import 'package:flutter_not_sepeti/model/category.dart';
import 'package:flutter_not_sepeti/utils/database_helper.dart';

class NotDetay extends StatefulWidget {
  final String title;

  NotDetay({super.key, required this.title});

  @override
  State<NotDetay> createState() => _NotDetayState();
}

class _NotDetayState extends State<NotDetay> {
  var formKey = GlobalKey<FormState>();
  late List<Categories> allCategories;
  late DatabaseHelper _databaseHelper;
  int secilenKategori = 1;
  int secilenOncelik=0;
  List<String> oncelikSecenekleri=["Düşük","Orta", "Yüksek"];

  @override
  void initState() {
    super.initState();
    allCategories = [];
    _databaseHelper = DatabaseHelper();
    _databaseHelper.getCategories().then((categories) {
      for (var category in categories) {
        allCategories.add(Categories.fromMap(category));
      }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(title: Text(widget.title)),
      body: allCategories.isEmpty
          ? Center(child: CircularProgressIndicator())
          : Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text("Kategori:", style: TextStyle(fontSize: 24)),
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 1,
                            horizontal: 24,
                          ),
                          margin: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Theme.of(context).primaryColor,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int>(
                              items: dropDownOption(),
                              value: secilenKategori,
                              onChanged: (value) {
                                secilenKategori = value!;
                                setState(() {});
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(padding: EdgeInsetsGeometry.all(2),
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Theme.of(context).primaryColor)
                        ),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Theme.of(context).primaryColor)
                        ),
                        hintText: "Başlık"
                      ),
                    ),),
                    Padding(padding: EdgeInsetsGeometry.all(2),
                      child: TextFormField(
                        maxLines: 4,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Theme.of(context).primaryColor)
                            ),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Theme.of(context).primaryColor)
                            ),
                            hintText: "İçerik",
                        ),
                      ),),
                    Row(
                      children: [
                        Text("Öncelik"),
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 1,
                            horizontal: 24,
                          ),
                          margin: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Theme.of(context).primaryColor,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int>(
                              items: oncelikSecenekleri
                                  .map(
                                    (oncelik) => DropdownMenuItem(
                                  value: oncelikSecenekleri.indexOf(oncelik),
                                  child: Text(oncelik,style: TextStyle(fontSize: 20),),
                                ),
                              )
                                  .toList(),
                              value: secilenOncelik,
                              onChanged: (value) {
                                secilenOncelik = value!;
                                setState(() {});
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                    OverflowBar(
                      spacing: 20,
                      children: [
                        ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))), child: Text("Vazgeç",style: TextStyle(fontSize: 15),)),
                        ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).primaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))), child: Text("Kaydet",style: TextStyle(fontSize: 15,color: Colors.white),))
                      ],
                    )
                    
                    
                  ],
                ),
              ),
            ),
    );
  }

  List<DropdownMenuItem<int>>? dropDownOption() {
    return allCategories
        .map(
          (category) => DropdownMenuItem(
            value: category.categoryId,
            child: Text(category.categoryName, style: TextStyle(fontSize: 20)),
          ),
        )
        .toList();
  }
}
