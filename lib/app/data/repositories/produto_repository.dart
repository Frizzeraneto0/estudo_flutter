import 'dart:convert';

import 'package:curso_flutter/app/data/http/exceptions.dart';
import 'package:curso_flutter/app/data/http/http_client.dart';
import 'package:curso_flutter/app/data/models/produto_model.dart';

abstract class IProdutoRepository {
  Future<List<ProdutoModel>> getProdutos();
}

class ProdutoRepository implements IProdutoRepository {
  final IHttpClient client;

  ProdutoRepository({required this.client});

  @override
  Future<List<ProdutoModel>> getProdutos() async {
    final Response = await client.get(url: 'https://dummyjson.com/products');

    if (Response.statusCode == 200) {
      final List<ProdutoModel> produtos = [];

      final body = jsonDecode(Response.body);

      body['products'].map((item) {
        final ProdutoModel produto = ProdutoModel.fromMap(item);
        produtos.add(produto);
      }).toList();

      return produtos;
    } else if (Response.statusCode == 404) {
      throw NotFoundException('A url informada não é válida');
    } else {
      throw Exception('Não foi possível buscar os produtos');
    }
  }
}
