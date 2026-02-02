import 'package:curso_fh/17_provider_app_noticias/models/news_models.dart';
import 'package:curso_fh/17_provider_app_noticias/theme/theme.dart';
import 'package:flutter/material.dart';

class ListaNoticias extends StatelessWidget {
  const ListaNoticias({super.key, required this.noticias});

  final List<Article> noticias ;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: noticias.length,
      itemBuilder: (BuildContext context, int index) {
        return _Noticia(noticia: noticias[index], index: index);
      },
    );
  }
}

class _Noticia extends StatelessWidget {
  const _Noticia({required this.noticia, required this.index});

  final Article noticia;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TarjetaTopBar(noticia: noticia, index: index,),
        _TarjetaTitulo(noticia: noticia,),
        _TarjetaImagen(noticia: noticia),
        _TarjetaBody(noticia: noticia),

        _TarjetaBotones(),

        SizedBox(height: 10,),
        Divider(),
      ],
    );
  }
}

class _TarjetaBotones extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RawMaterialButton(
          onPressed: (){},
          fillColor: darkTheme.primaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Icon(Icons.star_border),
        ),
        SizedBox(width: 10,),
        RawMaterialButton(
          onPressed: (){},
          fillColor: Colors.blue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Icon(Icons.more),
        ),
      ],
    );
  }
}

class _TarjetaBody extends StatelessWidget {
  const _TarjetaBody({ required this.noticia});

  final Article noticia;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal:15, vertical: 10 ),
      child: Text((noticia.description != null) ? noticia.description! : ''),
    );
  }
}

class _TarjetaImagen extends StatelessWidget {
  const _TarjetaImagen({ required this.noticia});

  final Article noticia;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.only(
        topLeft: Radius.circular(60),
        bottomRight: Radius.circular(60)
      ),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        child: (noticia.urlToImage != null)
              ? FadeInImage(placeholder: AssetImage('assets/img/giphy.gif'), image: NetworkImage('${noticia.urlToImage}'))
              : Image(image: AssetImage('assets/img/no-image.png')),
      ),
    );
  }
}

class _TarjetaTitulo extends StatelessWidget {
  const _TarjetaTitulo({required this.noticia});

final Article noticia;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal:15 ),
      child: Text(noticia.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),),
    );
  }
}

class _TarjetaTopBar extends StatelessWidget {
  const _TarjetaTopBar({
     required this.noticia, required this.index,
  });

  final Article noticia;
    final int index;


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2,horizontal: 10),
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Text('${index + 1}. ', style: TextStyle(color: darkTheme.primaryColor),),
          Text('${noticia.source.name}. ', style: TextStyle(color: darkTheme.primaryColor),)

        ],
      ),
    );
  }
}