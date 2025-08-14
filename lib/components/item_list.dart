import 'package:flutter/material.dart';
import 'package:panucci_delivery/cardapio.dart';

import '../models/item.dart';
import 'cartao.dart';

class ItemList extends StatelessWidget {
  // ALTERADO: Adicionado um parâmetro opcional 'lista'
  const ItemList({Key? key, this.categoria, this.lista}) : super(key: key);

  final String? categoria;
  final List<Item>? lista; // NOVO
  final List<Item> cardapio = todosOsItems;

  @override
  Widget build(BuildContext context) {
    // ALTERADO: A lista a ser usada agora é definida por uma condição
    final List<Item> itensFiltrados = lista ?? cardapio;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 32.0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 150),
        child: ListView.builder(
          itemBuilder: (context, index) {
            // ALTERADO: A lógica de filtragem agora é condicional
            if (categoria != null) {
              if (itensFiltrados[index].categoria == categoria) {
                return Cartao(item: itensFiltrados[index]);
              } else {
                return Container();
              }
            } else {
              // Se nenhuma categoria for fornecida, exibe o item (para a lista de favoritos)
              return Cartao(item: itensFiltrados[index]);
            }
          },
          scrollDirection: Axis.horizontal,
          itemCount: itensFiltrados.length,
        ),
      ),
    );
  }
}
