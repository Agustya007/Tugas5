import 'package:flutter/material.dart';
import 'package:AgusTugas5/model/makanan.dart';
import 'package:AgusTugas5/screen/halamandetail.dart';

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    var menus = Makanan();
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Utama")
        ),
      body: ListView.builder(
        itemCount: menus.menu.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: InkWell(
              hoverColor: const Color.fromARGB(255, 102, 98, 98),
              splashColor: const Color.fromARGB(255, 136, 84, 84),
              onTap: () {
                Navigator.push(
                  context, MaterialPageRoute(
                    builder: (context) => HalamanDetail(
                      menu: menus.menu[index], 
                      harga: menus.harga[index]
                      ),
                    )
                  );
              },
              child: ListTile(
                leading: Icon(
                  Icons.private_connectivity_rounded,
                  color: Colors.amber,
                ),
              title: Text(menus.menu[index]),
              subtitle: Text(menus.harga[index]),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: Colors.black,
              ),
            ),
            )

          );
      }
     ),
    );
  }
}
