import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  List<String> shaarlar = ['Bishkek', 'Osh', 'Naryn'];
  String bashtapkyshaar = 'Bishkek';
  double jash = 20;
  String genmale = 'Erkek';
  bool parol = true;
  bool urkssat = false;
  TextEditingController jashcontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();

  TextEditingController syrcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Катталуу 📝')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: jashcontroller,
                decoration: InputDecoration(
                  labelText: 'ATY',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: emailcontroller,
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: syrcontroller,
                obscureText: parol,
                decoration: InputDecoration(
                  labelText: 'Syrsoz',
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => parol = !parol),
                    icon: Icon(parol ? Icons.visibility_off : Icons.visibility),
                  ),
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: bashtapkyshaar,
                decoration: InputDecoration(
                  labelText: 'Shaar',
                  prefixIcon: Icon(Icons.location_city),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: shaarlar.map((shar) {
                  return DropdownMenuItem(child: Text(shar), value: shar);
                }).toList(),
                onChanged: (value) => setState(() => bashtapkyshaar = value!),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [Text('Jashhy: ${jash.toInt()}')],
              ),
              SizedBox(height: 10),
              Slider(
                value: jash,
                onChanged: (value) {
                  setState(() => jash = value);
                },
                max: 60,
                min: 10,
              ),
              Row(
                children: [
                  Text('Jynysy:'),
                  Radio(
                    value: 'Erkek',
                    groupValue: genmale,
                    onChanged: (value) => setState(() => genmale = value!),
                  ),
                  Text('Erkek'),
                  Radio(
                    value: 'Ayal',
                    groupValue: genmale,
                    onChanged: (value) => setState(() => genmale = value!),
                  ),
                  Text('Ayal'),
                ],
              ),
              CheckboxListTile(
                title: Text('Sharttarga razymyn'),
                value: urkssat,
                onChanged: (value) => setState(() => urkssat = value!),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: urkssat
                    ? () {
                        print('shaar:${jashcontroller.text}');
                        print('shaar:${emailcontroller.text}');
                        print('shaar:$bashtapkyshaar');
                        print('Jashy:${jash.toInt()}');
                        print('Jynysy:$genmale');
                      }
                    : null,
                child: Text('Kattaluu'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    jashcontroller.dispose();
    emailcontroller.dispose();
    syrcontroller.dispose();
    super.dispose();
  }
}

void main() => runApp(MaterialApp(home: RegisterPage()));
