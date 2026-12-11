import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

void main() {
  cep(cep: entrada());
}

String entrada() {
  while (true) {
    print('Digite seu cep !');
    final String? entrada = stdin.readLineSync();

    if (entrada == null || entrada.isEmpty) {
      print('ERRO !  Digite seu CEp novamente.');
      continue;
    }

    if (int.tryParse(entrada) == null || entrada.length != 8) {
      print('ERRO ! Digite seu Cep novamente.');
      continue;
    }

    return entrada;
  }
}

void cep({required String cep}) async {
  final Uri url = Uri.https('viacep.com.br', '/ws/$cep/json/');

  try {
    var response = await http.get(url);

    if (response.statusCode == 200) {
      Map<String, dynamic> parsedJson = jsonDecode(response.body);

      Cep cep = Cep.fromjson(map: parsedJson);

      print(cep);

      Map<String, dynamic> mapJson = cep.toJson();

      String toJson = jsonEncode(mapJson);

      print('\n $toJson ');
      
    } else {
      throw Exception('ERRO ! ao consumir a API StatusCode: ${response.body}');
    }
  } catch (e, s) {
    print('Exceção:$e');
    print('Stack Trace: $s');
  }
}

class Cep {
  final String cep;
  final String logradouro;
  final String complemento;
  final String unidade;
  final String bairro;
  final String localidade;
  final String uf;
  final String estado;
  final String regiao;
  final String ibge;
  final String gia;
  final String ddd;
  final String siafi;

  const Cep({
    required this.cep,
    required this.logradouro,
    required this.complemento,
    required this.unidade,
    required this.bairro,
    required this.localidade,
    required this.uf,
    required this.estado,
    required this.regiao,
    required this.ibge,
    required this.ddd,
    required this.gia,
    required this.siafi,
  });

  factory Cep.fromjson({required Map<String, dynamic> map}) {
    return Cep(
      cep: map['cep'],
      logradouro: map['logradouro'],
      complemento: map['complemento'],
      unidade: map['unidade'],
      bairro: map['bairro'],
      localidade: map['localidade'],
      uf: map['uf'],
      estado: map['estado'],
      regiao: map['regiao'],
      ibge: map['ibge'],
      ddd: map['ddd'],
      gia: map['gia'],
      siafi: map['siafi'],
    );
  }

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
    'cep: $cep,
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
      siafi: $siafi
    ''';
  }
}
