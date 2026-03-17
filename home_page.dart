import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {

  final String name;

  HomePage(this.name);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  TextEditingController s1 = TextEditingController();
  TextEditingController s2 = TextEditingController();
  TextEditingController s3 = TextEditingController();
  TextEditingController s4 = TextEditingController();
  TextEditingController s5 = TextEditingController();
  TextEditingController s6 = TextEditingController();

  String result = "";

  void calculateCGPA() {

    double m1 = double.parse(s1.text);
    double m2 = double.parse(s2.text);
    double m3 = double.parse(s3.text);
    double m4 = double.parse(s4.text);
    double m5 = double.parse(s5.text);
    double m6 = double.parse(s6.text);

    double avg = (m1+m2+m3+m4+m5+m6)/6;
    double cgpa = avg/9.5;

    setState(() {
      result =
          "Average Marks: ${avg.toStringAsFixed(2)}\nCGPA: ${cgpa.toStringAsFixed(2)} / 10";
    });
  }

  Widget subjectBox(String name, TextEditingController c){

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),

      child: TextField(
        controller: c,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: name,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome ${widget.name}"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            subjectBox("Subject 1", s1),
            subjectBox("Subject 2", s2),
            subjectBox("Subject 3", s3),
            subjectBox("Subject 4", s4),
            subjectBox("Subject 5", s5),
            subjectBox("Subject 6", s6),

            SizedBox(height:20),

            ElevatedButton(
              onPressed: calculateCGPA,
              child: Text("Calculate CGPA"),
            ),

            SizedBox(height:20),

            Text(result, style: TextStyle(fontSize:20))
          ],
        ),
      ),
    );
  }
}
