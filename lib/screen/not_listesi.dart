import 'package:flutter/material.dart';
import 'package:flutter_not_sepeti/model/category.dart';
import 'package:flutter_not_sepeti/screen/not_detay.dart';
import 'package:flutter_not_sepeti/utils/database_helper.dart';

class NotListesi extends StatelessWidget {
  NotListesi({super.key});

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Not Sepeti"),
        centerTitle: true,
        elevation: 0,
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "KategoriEkle",
            onPressed: () {
              buildShowDialog(context);
            },
            mini: true,
            tooltip: "Kategori ekle",
            child: Icon(Icons.add_circle),
          ),
          FloatingActionButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => NotDetay(title: "Yeni Not"),
                ),
              );
            },
            heroTag: "NotEkle",
            tooltip: "Not ekle",
            child: Icon(Icons.add),
          ),
        ],
      ),
      body: Container(),
    );
  }

  Future<dynamic> buildShowDialog(BuildContext context) {
    var formKey = GlobalKey<FormState>();
    String yeniKategori = "";
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: Text("Kategori Ekle"),
          children: [
            Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  onSaved: (value) {
                    if (value!.length > 3) {
                      yeniKategori = value;
                    }
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Kategori Adı",
                  ),
                  validator: (value) {
                    if (value == null || value.length < 3) {
                      return "En az 3 karakter girmelisiniz";
                    }
                    return null;
                  },
                ),
              ),
            ),

            Center(
              child: OverflowBar(
                spacing: 20,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                    child: Text("Vazgeç"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();
                        _databaseHelper
                            .addCategory(Categories(yeniKategori))
                            .then((categoryId) {
                              if (categoryId > 0) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Kategor eklendi"),
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              }
                            });
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                    child: Text("Kaydet",style: TextStyle(color: Colors.white),),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
