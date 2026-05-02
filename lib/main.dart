// import 'package:duasembilanapril/second_page.dart';
import 'package:duasembilan_29_april_2026/delete_contact.dart';
import 'package:duasembilan_29_april_2026/page2.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController teksnama = TextEditingController();
  TextEditingController teksnis = TextEditingController();
  TextEditingController teksrayon = TextEditingController();
  List<String> penampungText = ["Rafa"];

  void tambahData() {
    setState(() {
      penampungText.add(teksnama.text);
      penampungText.add(teksnis.text);
      penampungText.add(teksrayon.text);
    });
  }

  void hapusData() {
    penampungText.remove("Rafa");
  }

  // map chats
  List<Map<String, String>> chats = [
    {
      "pengirim": "Nasywa",
      "penerima": "Nico",
      "isiPesan": "Bro! Yok ngoding flutter bersama kelompok",
    },
    {
      "pengirim": "Daffa",
      "penerima": "Riza",
      "isiPesan": "Tunduh euy.... yok bolos",
    },
    {"pengirim": "Ghaniel", "penerima": "Dzakir", "isiPesan": "Yok ngopi!"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Widget Input"),
      ),
      body:
          // widget input textfield/textformfield
          // Column(
          //   children: [
          //     //teks dari list
          //     // Text(penampungText.toString()),
          //     // TextField(
          //     //   controller: teksnama, //handle input
          //     // ),
          //     // TextField(
          //     //   controller: teksnis, //handle input
          //     // ),
          //     // TextField(
          //     //   controller: teksrayon, //handle input
          //     // ),
          //     // ElevatedButton(
          //     //   onPressed: () {
          //     //     tambahData();
          //     //   },
          //     //   child: Text("input"),
          //     // ),
          //     // SizedBox(height: 10),
          //     // ElevatedButton(
          //     //   onPressed: () {
          //     //     setState(() {
          //     //       hapusData();
          //     //     });
          //     //   },
          //     //   child: Text("hapus"),
          //     // ),
          //     // Text(chats[0]["isiPesan"].toString()),
          //     ListTile(
          //       leading: Icon(Icons.person),
          //       title: Text(chats[0]["pengirim"].toString()),
          //       subtitle: Text(chats[0]["isiPesan"].toString()),
          //     ),
          //     ListTile(
          //       leading: Icon(Icons.person),
          //       title: Text(chats[1]["pengirim"].toString()),
          //       subtitle: Text(chats[1]["isiPesan"].toString()),
          //     ),
          //   ],
          // ),
          ListView.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              return InkWell(
                onLongPress: () {
                  setState(() {
                    chats.removeAt(index);
                  });
                },
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Page2(chats2: chats[index],),));
                },
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text(chats[index]["pengirim"].toString()),
                  subtitle: Text(chats[index]["isiPesan"].toString()),
                ),
              );
            },
          ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //     builder: (context) => Page2(data: penampungText,),
          //   ),
          // );
          Navigator.push(context, MaterialPageRoute(builder: (context) => DeleteContact(),));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
