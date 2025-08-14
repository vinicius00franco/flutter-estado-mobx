// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favoritos_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$FavoritosStore on _FavoritosStore, Store {
  Computed<bool>? _$listaVaziaComputed;

  @override
  bool get listaVazia =>
      (_$listaVaziaComputed ??= Computed<bool>(() => super.listaVazia,
              name: '_FavoritosStore.listaVazia'))
          .value;

  late final _$favoritosAtom =
      Atom(name: '_FavoritosStore.favoritos', context: context);

  @override
  ObservableList<Item> get favoritos {
    _$favoritosAtom.reportRead();
    return super.favoritos;
  }

  @override
  set favoritos(ObservableList<Item> value) {
    _$favoritosAtom.reportWrite(value, super.favoritos, () {
      super.favoritos = value;
    });
  }

  late final _$_FavoritosStoreActionController =
      ActionController(name: '_FavoritosStore', context: context);

  @override
  void toggleFavorito(Item item) {
    final _$actionInfo = _$_FavoritosStoreActionController.startAction(
        name: '_FavoritosStore.toggleFavorito');
    try {
      return super.toggleFavorito(item);
    } finally {
      _$_FavoritosStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
favoritos: ${favoritos},
listaVazia: ${listaVazia}
    ''';
  }
}
