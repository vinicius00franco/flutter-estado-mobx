   - Na tela de `Checkout`, adicione uma seção para exibir o endereço selecionado e um botão para alterá-lo.
  @action
  void setTermoBusca(String value) {
    termoBusca = value;
  }
}

part 'endereco_store.g.dart';

class EnderecoStore = _EnderecoStoreBase with _$EnderecoStore;

abstract class _EnderecoStoreBase with Store {
  @observable
  ObservableList<String> enderecos = ObservableList<String>();

  @observable
  String? enderecoSelecionado;
import 'package:mobx/mobx.dart';
  @action
  void adicionarEndereco(String endereco) {
    enderecos.add(endereco);
  }

  @action
  void removerEndereco(String endereco) {
    enderecos.remove(endereco);
  }

  @action
  void selecionarEndereco(String endereco) {
    enderecoSelecionado = endereco;
  }
}
import '../models/item.dart';

part 'pedido_store.g.dart';
import 'package:mobx/mobx.dart';
class PedidoStore = _PedidoStoreBase with _$PedidoStore;

abstract class _PedidoStoreBase with Store {
  @observable
  ObservableList<Pedido> pedidos = ObservableList<Pedido>();

  @action
  void confirmarPedido(List<Item> itens, double total) {
    final pedido = Pedido(itens: itens, total: total, data: DateTime.now());
    pedidos.add(pedido);
  }
}

class Pedido {
  final List<Item> itens;
  final double total;
  final DateTime data;

  Pedido({required this.itens, required this.total, required this.data});
}
import '../models/item.dart';

part 'favoritos_store.g.dart';

class FavoritosStore = _FavoritosStoreBase with _$FavoritosStore;

abstract class _FavoritosStoreBase with Store {
  @observable
  ObservableList<Item> favoritos = ObservableList<Item>();

  @action
  void adicionarFavorito(Item item) {
    if (!favoritos.contains(item)) {
      favoritos.add(item);
    }
  }

  @action
  void removerFavorito(Item item) {
    favoritos.remove(item);
  }

  @computed
  bool isFavorito(Item item) => favoritos.contains(item);
}
