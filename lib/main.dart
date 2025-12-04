import 'package:flutter/material.dart';
import 'package:praktikumt7/models/keranjang.dart';
import 'package:praktikumt7/screens/ProductScreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => Keranjang(),
    child: MaterialApp(
      title: 'Provider',
      debugShowCheckedModeBanner: false,
      home: Productscreen(),
    ),
   )
  );
}
