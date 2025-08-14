import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';

import '../components/item_list.dart';
import '../components/categoria_text.dart';
import '../components/search_input.dart';
import '../components/theme_toggle_button.dart';
import '../store/carrinho_store.dart';
import '../screens/checkout.dart';
import '../store/favoritos_store.dart'; // NOVO: Importe a store de favoritos

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final TextEditingController searchTextController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final carrinhoStore = Provider.of<CarrinhoStore>(context, listen: false);
    final favoritosStore = Provider.of<FavoritosStore>(context, listen: false); // NOVO: Acesse a store

    return Scaffold(
      appBar: AppBar(
        title: Text('Panucci Delivery'),
        actions: [
          ThemeToggleButton(),
          SizedBox(width: 8),
        ],
      ),
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: SearchInput(searchTextController: searchTextController),
          ),

          // NOVO: Seção de Favoritos Reativa
          Observer(
            builder: (_) {
              if (favoritosStore.listaVazia) {
                return const SliverToBoxAdapter(child: SizedBox.shrink());
              }
              return const SliverToBoxAdapter(
                child: CategoriaText(titulo: "Favoritos"),
              );
            },
          ),
          Observer(
            builder: (_) {
              if (favoritosStore.listaVazia) {
                return const SliverToBoxAdapter(child: SizedBox.shrink());
              }
              return SliverToBoxAdapter(
                // Usa o novo parâmetro 'lista' do ItemList
                child: ItemList(lista: favoritosStore.favoritos),
              );
            },
          ),

          const SliverToBoxAdapter(
            child: CategoriaText(titulo: "Mais comprados"),
          ),
          // ALTERADO: Especifica o parâmetro 'categoria'
          const SliverToBoxAdapter(
            child: ItemList(categoria: "mais comprados"),
          ),
          const SliverToBoxAdapter(
            child: CategoriaText(titulo: "Para o almoço"),
          ),
          // ALTERADO: Especifica o parâmetro 'categoria'
          const SliverToBoxAdapter(
            child: ItemList(categoria: "para o almoço"),
          ),
          const SliverToBoxAdapter(
            child: CategoriaText(titulo: "Para dividir"),
          ),
          // ALTERADO: Especifica o parâmetro 'categoria'
          const SliverToBoxAdapter(
            child: ItemList(categoria: "para dividir"),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Observer(
                builder: (_) => !carrinhoStore.listaVazia
                    ? Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Checkout(homeContext: context),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(double.infinity, 50),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Ver carrinho'),
                              Text('${carrinhoStore.totalItens} itens'),
                            ],
                          ),
                        ),
                      )
                    : SizedBox.shrink(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
