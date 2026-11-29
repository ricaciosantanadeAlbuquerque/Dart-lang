import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

void main() {
  cep(cep: entrada());
}

String entrada() {
  while (true) {
    print('Por favor digite seu CEP');
    final String? entrada = stdin.readLineSync();

    if (entrada == null || entrada.isEmpty) {
      print('ERRO!! por favor digite seu CEP novamente.');
      continue;
    }

    if (int.tryParse(entrada) == null || entrada.length != 8) {
      print('ERRO!! Por favor Digite seu  CEP novamente.');
      continue;
    }

    return entrada;
  }
}

void cep({required String cep}) async {
  final Uri url = Uri.https(
    'viacep.com.br',
    '/ws/$cep/json/',
  );

  try {
    var response = await http.get(url);

    if (response.statusCode == 200) {
      //? DECODE
      Map<String, dynamic> parsedJson = jsonDecode(response.body);

      //? Serialização
      Cep cep = Cep.fromJson(parsedJson);

      print('Objeto: ${cep.toString()}\n');

      //? ENCODE

      Map<String, dynamic> map = cep.toJson();
      String toJson = jsonEncode(map);

      print('Tojson:$toJson\n');
    } else {
      throw Exception(
        'Erro na requisição da API StatusCode: ${response.statusCode}',
      );
    }
  } catch (e, s) {
    print('Exceção:$e');
    print('Stack Trace$s');
  }
}

class Cep {
  String? cep;
  String? logradouro;
  String? complemento;
  String? unidade;
  String? bairro;
  String? localidade;
  String? uf;
  String? estado;
  String? regiao;
  String? ibge;
  String? gia;
  String? ddd;
  String? siafi;

  Cep({
    this.cep,
    this.logradouro,
    this.complemento,
    this.unidade,
    this.bairro,
    this.localidade,
    this.uf,
    this.estado,
    this.regiao,
    this.ibge,
    this.gia,
    this.ddd,
    this.siafi,
  });

  Cep.fromJson(Map<String, dynamic> json)
    : this(
        cep: json['cep'],
        logradouro: json['logradouro'],
        complemento: json['complemento'],
        unidade: json['unidade'],
        bairro: json['bairro'],
        localidade: json['localidade'],
        uf: json['uf'],
        estado: json['estado'],
        regiao: json['regiao'],
        ibge: json['ibge'],
        gia: json['gia'],
        ddd: json['ddd'],
        siafi: json['siafi'],
      );

  Map<String, dynamic> toJson() {
    return {
      'cep': cep,
      'logradouro': logradouro,
      'complemento': complemento,
      'unidade': unidade,
      'bairro': bairro,
      'localidade': localidade,
      'uf': uf,
      'estado': estado,
      'regiao': regiao,
      'ibge': ibge,
      'gia': gia,
      'ddd': ddd,
      'siafi': siafi,
    };
  }

  @override
  String toString() {
    return '''
      cep: $cep,
      logradouro: $logradouro,
      complemento: $complemento,
      unidade: $unidade,
      bairro: $bairro,
      localidade: $localidade,
      uf: $uf,
      estado: $estado,
      regiao: $regiao,
      ibge: $ibge,
      gia: $gia,
      ddd: $ddd,
      siafi: $siafi,

''';
  }
}
