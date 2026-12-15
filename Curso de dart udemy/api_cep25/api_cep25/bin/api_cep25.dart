import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

 Future<void> main(List<String> args)async => cep(cep: entradaCep());

String entradaCep() {
  while (true) {
    print('Digite seu Cep !');
    final String? entrada = stdin.readLineSync();

    if (entrada == null || entrada.isEmpty) {
      print('ERRO: digite o seu cep novamente !');
      continue;
    }

    if (int.tryParse(entrada) == null || entrada.length != 8) {
      print('ERRO: digite o seu cep novamente !');
      continue;
    }

    return entrada;
  }
}

 Future<void> cep({required String cep}) async {
  final Uri url = Uri.https('viacep.com.br', '/ws/$cep/json/');

  try {
    var response = await http.get(url);

    if (response.statusCode == 200) {
      
      //? DECODE
      Map<String, dynamic> parsedJson = jsonDecode(response.body);

      //? VERIFICAÇÃO
    if (parsedJson['erro'] == 'true') {
    print('CEP não encontrado! Tente novamente.');
    return;
}

      //? Serialização
      Cep dadosCep = Cep.fromJson(map: parsedJson);

      print('Objeto: ${dadosCep.toString()}');
    } else {
      throw Exception('ERRO: StatusCode: ${response.statusCode}');
    }
  } catch (e, s) {
    print('exceção:$e');
    print('StackTrace:$s');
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

  Cep({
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
    required this.gia,
    required this.ddd,
    required this.siafi,
  });

  factory Cep.fromJson({required Map<String, dynamic> map}) {
    return Cep(
      cep: map['cep']?.toString() ?? '',
      logradouro: map['logradouro']?.toString() ?? '',
      complemento: map['complemento']?.toString() ?? '',
      unidade: map['unidade']?.toString() ?? '',
      bairro: map['bairro']?.toString() ?? '',
      localidade: map['localidade']?.toString() ?? '',
      uf: map['uf']?.toString() ?? '',
      estado: map['estado']?.toString() ?? '',
      regiao: map['regiao']?.toString() ?? '',
      ibge: map['ibge']?.toString() ?? '',
      gia: map['gia']?.toString() ?? '',
      ddd: map['ddd']?.toString() ?? '',
      siafi: map['siafi']?.toString() ?? ''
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
