import 'package:mobx/mobx.dart';
import '../models/item.dart';

part 'favoritos_store.g.dart';

class FavoritosStore = _FavoritosStore with _$FavoritosStore;

abstract class _FavoritosStore with Store {
  @observable
  ObservableList<Item> favoritos = ObservableList<Item>();

  @action
  void toggleFavorito(Item item) {
    if (isFavorito(item)) {
      favoritos.remove(item); // Alterado para remover diretamente o objeto
    } else {
      favoritos.add(item);
    }
  }

  bool isFavorito(Item item) {
    return favoritos.contains(item); // Alterado para verificar diretamente o objeto
  }

  @computed
  bool get listaVazia => favoritos.isEmpty;
}
