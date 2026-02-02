import 'package:curso_fh/17_provider_app_noticias/pages/tabs_page.dart';
import 'package:curso_fh/17_provider_app_noticias/services/news_services.dart';
import 'package:curso_fh/17_provider_app_noticias/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyApp17 extends StatelessWidget {
  const MyApp17({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NewsServices()),
      ],
      child: MaterialApp(
        title: 'App Noticias Provider',
        debugShowCheckedModeBanner: false,
        theme: darkTheme,
        home: TabsPage(),
      ),
    );
  }
}