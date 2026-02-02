import 'package:curso_fh/17_provider_app_noticias/models/category_models.dart';
import 'package:curso_fh/17_provider_app_noticias/services/news_services.dart';
import 'package:curso_fh/17_provider_app_noticias/widgets/lista_noticias.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TabsPage2 extends StatelessWidget {
  const TabsPage2({super.key});

  @override
  Widget build(BuildContext context) {
    final NewsServices newsServices = Provider.of<NewsServices>(context);
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            _ListaCategorias(),
            Expanded(child: ListaNoticias(noticias: newsServices.getArticlesCategoriaSeleccionada ?? []))
          ],
        ),
      ),
    );
  }
}

class _ListaCategorias extends StatelessWidget {


  @override
  Widget build(BuildContext context) {

    final categories = Provider.of<NewsServices>(context).categories;

    return SizedBox(
      height: 100,
      child: ListView.builder(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (BuildContext context, int index) {

        final cName = categories[index].name;

          return SizedBox(
            width: 108,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  _CategoryButton(categoria: categories[index],),
                  SizedBox(height: 5),
                  Text(cName[0].toUpperCase() + cName.substring(1), style: TextStyle(color: Colors.white),),
                ],
              ),
            ),
          );
        }
        ),
    );
  }
}

class _CategoryButton extends StatelessWidget {

  final Category categoria;

  const _CategoryButton({required this.categoria});


  @override
  Widget build(BuildContext context) {

    final NewsServices newsServices = Provider.of<NewsServices>(context);


    return GestureDetector(
      onTap: () {
        final NewsServices newsServices = Provider.of<NewsServices>(context , listen: false);
        newsServices.selectedCategory = categoria.name;
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white
        ),
        child: Icon(
          categoria.icon,
          color: (newsServices.selectedCategory == categoria.name) ? Colors.red : Colors.black54,
          ),
      ),
    );
  }
}