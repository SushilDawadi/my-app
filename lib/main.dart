import 'package:flutter/material.dart';
import 'package:my_app/provider/auth_provider.dart';
import 'package:my_app/provider/new_product_provider.dart';

import 'package:provider/provider.dart';

import 'app/aura_app.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NewProductProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const AuraApp(),
    ),
  );
}

