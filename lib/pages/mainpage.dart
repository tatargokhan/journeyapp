import 'package:flutter/material.dart';
import 'package:journeyapp/data/dataservice.dart';
import 'package:journeyapp/pages/detailpage.dart';
import 'package:journeyapp/constants/color.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final DataService dataService = DataService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      appBar: AppBar(
        backgroundColor: bgcolor,
        title: Center(child: Text("Gezi Rehberin",style: TextStyle(color: titlecolor,fontWeight: FontWeight.bold,fontSize: 22),)),
        actions: [
          IconButton(onPressed: () {
            
          }, icon: Icon(Icons.search),),
        ],
      ),
      body: ProvinceList(),
    );
  }

  FutureBuilder<List<Map<String, dynamic>>> ProvinceList() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: dataService.getCities(),
      builder: (context, snapshot) {
        // Hata durumu
        if (snapshot.hasError) {
          return Center(child: Text("Bir hata oluştu: ${snapshot.error}"));
        }

        // Veriler bekleniyor
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        // Veriler geldi
        if (snapshot.hasData && snapshot.data!.isNotEmpty) {
          final cities = snapshot.data!;
          cities.sort((a, b) {
          // plate_number değerlerini int'e çevirip karşılaştırma yapıyoruz
          final plateA = int.tryParse(a['plate_number'].toString()) ?? 0;
          final plateB = int.tryParse(b['plate_number'].toString()) ?? 0;
          return plateA.compareTo(plateB);
        });
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,crossAxisSpacing: 15,mainAxisSpacing: 15),
              itemCount: cities.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => DetailPage(city: cities[index],),),);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: chartcolor,
                      borderRadius: BorderRadius.circular(8)
                    ),
                    child: Column(
                      children: [
                        Expanded(
                      flex: 4,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                        child: Image.asset(
                          cities[index]['image_path']!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(cities[index]['plate_number'].toString(),style: TextStyle(fontSize: 18,color: txtcolor),),
                            SizedBox(width: 5,),
                            Text(cities[index]['name'],style: TextStyle(fontSize: 18,color: txtcolor),),
                          ],
                        )
                      ),
                    ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        } else {
          // Veri yoksa
          return Center(child: Text("Hiç il bulunamadı."));
        }
      },
    );
  }
}