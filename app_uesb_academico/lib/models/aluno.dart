// lib/models/aluno.dart

/// 1. CLASSE ABSTRATA (Molde base / Planta baixa)
/// Não pode ser instanciada diretamente com Pessoa().
/// Serve de contrato e base para classes concretas como Aluno.
abstract class Pessoa {
  // Atributo privado ('_'): só pode ser acessado diretamente dentro deste arquivo.
  // 'late' avisa ao Dart que o valor será atribuído antes de ser lido.
  late int _id;

  // Atributo público de instância.
  String nome;

  // Construtor posicional: recebe o nome e já guarda no atributo da classe.
  Pessoa(this.nome);

  // GETTER (Visor autorizado): permite ler o valor de _id fora do arquivo.
  int get id => _id;

  // SETTER (Porteiro / Regra de negócio): valida antes de gravar em _id.
  set id(int novoId) {
    if (novoId > 0) {
      _id = novoId;
    } else {
      throw ArgumentError('O identificador deve ser estritamente positivo.');
    }
  }
}

/// 2. MIXIN (Módulo encaixável / Peça de Lego)
/// Reaproveita atributos e validações sem precisar de herança múltipla.
mixin Ano {
  late int _ano;

  int get ano => _ano;

  set ano(int novoAno) {
    if (novoAno >= 2020 && novoAno <= DateTime.now().year + 1) {
      _ano = novoAno;
    } else {
      throw ArgumentError(
        'Ano letivo inválido (deve estar entre 2020 e o próximo ano).',
      );
    }
  }
}

/// 3. SUBCLASSE CONCRETA (Produto final montado)
/// 'extends Pessoa': herda nome, _id, get id e set id.
/// 'with Ano': acopla _ano, get ano e set ano.
class Aluno extends Pessoa with Ano {
  double nota1;
  double nota2;

  // Construtor com parâmetros nomeados ({ }) e obrigatórios (required).
  // ': super(nome)' envia o nome para o construtor da classe pai (Pessoa).
  Aluno({
    required String nome,
    required int id,
    required int anoLetivo,
    this.nota1 = 0.0,
    this.nota2 = 0.0,
  }) : super(nome) {
    // Aciona os setters de Pessoa e do mixin Ano para validar os dados na criação.
    this.id = id;
    ano = anoLetivo;
  }

  // GETTER CALCULADO: calcula a média na hora, sem gastar memória extra.
  double get media => (nota1 + nota2) / 2;

  // SERIALIZAÇÃO (Arrumar a mala): converte o objeto Dart em Map para o Firestore.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'ano': ano,
      'nota1': nota1,
      'nota2': nota2,
      'media': media,
    };
  }

  // CONSTRUTOR FACTORY (Desfazer a mala): reconstrói um Aluno a partir de um Map.
  factory Aluno.fromMap(Map<String, dynamic> map) {
    return Aluno(
      nome: map['nome'] as String? ?? 'Sem nome',
      id: (map['id'] as num?)?.toInt() ?? 1,
      anoLetivo: (map['ano'] as num?)?.toInt() ?? DateTime.now().year,
      nota1: (map['nota1'] as num?)?.toDouble() ?? 0.0,
      nota2: (map['nota2'] as num?)?.toDouble() ?? 0.0,
    );
  }
}