import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';

import '../models/item.dart';
import '../store/carrinho_store.dart';
import '../store/item_store.dart';

class Contador extends StatefulWidget {
  const Contador({Key? key, required this.item}) : super(key: key);
  final Item item;

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  final ItemStore itemStore = ItemStore();
  late final CarrinhoStore carrinhoStore;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Inicializa o contador com a quantidade de itens já existentes no carrinho
    carrinhoStore = Provider.of<CarrinhoStore>(context, listen: false);
    final int quantidadeNoCarrinho = carrinhoStore.listaItem
        .where((item) => item.nome == widget.item.nome)
        .length;
    itemStore.setContador(quantidadeNoCarrinho);
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              if (itemStore.valorContador > 0) {
                itemStore.removerItem();
                carrinhoStore.removeCarrinho(widget.item);
              }
            },
            child: const Icon(
              Icons.remove_circle_outline,
              size: 20,
            ),
          ),
          Text(itemStore.valorContador.toString()),
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              itemStore.adicionaItem();
              carrinhoStore.adicionaCarrinho(widget.item);
            },
            child: const Icon(
              Icons.add_circle_outline,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
