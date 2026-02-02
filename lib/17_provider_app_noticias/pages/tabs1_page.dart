import 'package:curso_fh/17_provider_app_noticias/services/news_services.dart';
import 'package:curso_fh/17_provider_app_noticias/widgets/lista_noticias.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TabsPage1 extends StatelessWidget {
  const TabsPage1({super.key});

  @override
  Widget build(BuildContext context) {

    final NewsServices newsServices = Provider.of<NewsServices>(context);

    return Scaffold(
      body: (newsServices.headlines.isEmpty == true)
        ? const Center(child: CircularProgressIndicator(),)
        : ListaNoticias(noticias: newsServices.headlines,)
    );
  }

}