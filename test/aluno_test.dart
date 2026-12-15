// test/aluno_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:app_uesb_academico/models/aluno.dart';

void main() {
  group('Testes da classe Aluno', () {
    test('média de 8 e 6 deve ser 7', () {
      final aluno = Aluno(
        nome: 'Lucas',
        id: 1,
        anoLetivo: DateTime.now().year,
        nota1: 8.0,
        nota2: 6.0,
      );
      expect(aluno.media, 7.0);
    });

    test('matrícula zero ou negativa deve dar erro', () {
      expect(
        () => Aluno(nome: 'Ana', id: -1, anoLetivo: DateTime.now().year),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('ano letivo fora do intervalo deve dar erro', () {
      expect(
        () => Aluno(nome: 'Ana', id: 2, anoLetivo: 2010),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('converter para Map e reconstruir mantém os dados', () {
      final original = Aluno(
        nome: 'Carla',
        id: 15,
        anoLetivo: DateTime.now().year,
        nota1: 9.0,
        nota2: 10.0,
      );
      final reconstruido = Aluno.fromMap(original.toMap());
      expect(reconstruido.nome, 'Carla');
      expect(reconstruido.id, 15);
      expect(reconstruido.ano, DateTime.now().year);
      expect(reconstruido.media, 9.5);
    });
  });
}