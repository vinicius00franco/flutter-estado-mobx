import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart'; // NOVO
import 'package:panucci_delivery/components/contador.dart';
import 'package:provider/provider.dart'; // NOVO

import '../models/item.dart';
import '../store/favoritos_store.dart'; // NOVO

class Cartao extends StatelessWidget {
  const Cartao({Key? key, required this.item}) : super(key: key);
  final Item item;

  @override
  Widget build(BuildContext context) {
    // NOVO: Acessa a FavoritosStore
    final favoritosStore = Provider.of<FavoritosStore>(context, listen: false);

    return Card(
      color: const Color(0xFFF6F6F6),
      elevation: 0,
      clipBehavior: Clip.hardEdge,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 134),
        // NOVO: Usaremos um Stack para sobrepor o ícone na imagem
        child: Stack(
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Image(
                  image: AssetImage(item.uri),
                  width: double.infinity,
                  height: 50,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(bottom: 8.0),
                        child: Text(
                          item.nome,
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(bottom: 8.0),
                        child: Text("R\$ ${item.preco.toStringAsFixed(2)}"),
                      ),
                      Contador(item: item),
                    ],
                  ),
                ),
              ],
            ),
            // NOVO: Widget do botão de favorito
            Positioned(
              top: 4,
              right: 4,
              child: Observer( // Torna o ícone reativo
                builder: (_) {
                  return InkWell(
                    onTap: () {
                      favoritosStore.toggleFavorito(item);
                    },
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.7),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        favoritosStore.isFavorito(item)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Theme.of(context).primaryColor,
                        size: 18,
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
