import 'package:flutter/material.dart';
import 'dart:math';

class Pagina1 extends StatefulWidget{
  const Pagina1({super.key});
  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Item{
  final String clave;
  final String nombre;
  final String correo;
  Item(this.clave, this.nombre,this.correo);
}

class Clase extends State<Pagina1>{
  TextEditingController nombre = TextEditingController();
  TextEditingController correo = TextEditingController();
  List<Item> items = [];

void _agregar() async{
 setState(() {
     final String n = nombre.text;
     final String c = correo.text;

     // Random de 100 a 1000
     int numero = Random().nextInt(900) + 100;

     if(n.isNotEmpty && c.isNotEmpty){
        final String clave = n.substring(0,2).toUpperCase() + numero.toString();

        items.add(Item(clave, n, c));

        nombre.clear();
        correo.clear();
     }else{
       ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Faltan datos")),
      );
     }
   });
}

void _eliminar(int index){
  setState(() {
    items.removeAt(index);
  });
}

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(
      title: Text('Pagina 1'),
      backgroundColor: const Color.fromARGB(255, 201, 58, 156),
    ),
    body: Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [

          // FORMULARIO
          Card(
            elevation: 10,
            shape: BeveledRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  TextField(
                    controller: nombre,
                    decoration: InputDecoration(
                      labelText: 'Escribe tu nombre',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: correo,
                    decoration: InputDecoration(
                      labelText: 'Escribe tu correo',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email),
                    ),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _agregar, 
                      label: Text('Agregar'),
                      icon: Icon(Icons.add),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          // LISTA
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index){
                final item = items[index];
                return Card(
                  child: ListTile(
                    title: Text("${item.clave} - ${item.nombre}"),
                    subtitle: Text(item.correo),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: const Color.fromARGB(255, 185, 21, 10)),
                      onPressed: (){
                        _eliminar(index);
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    ),
   );
  }
}