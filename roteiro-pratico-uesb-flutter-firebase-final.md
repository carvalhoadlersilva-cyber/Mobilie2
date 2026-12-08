# Roteiro de Aula Prática: Aplicação Acadêmica Flutter Web com Firebase Firestore

**UNIVERSIDADE ESTADUAL DO SUDOESTE DA BAHIA – UESB**  
**Pró-Reitoria de Graduação | Diretoria de Educação a Distância (EaD)**  
**Curso Superior de Tecnologia em Análise e Desenvolvimento de Sistemas**  
**Disciplina:** Desenvolvimento de Aplicações Móveis  
**Atividade:** Prática Integrada em Duplas — Semana 2  
**Tema:** Construção de aplicação Web com Flutter integrada ao banco de dados em nuvem Google Firebase Cloud Firestore  

---

## 1. Descritivo Geral da Aplicação e Objetivos Pedagógicos

### 1.1 Visão Geral do Projeto
O projeto **App Acadêmico UESB — Cadastro e Consulta de Alunos e Notas** consiste no desenvolvimento de uma aplicação cliente-servidor para cadastro e consulta de registros acadêmicos. O objetivo central é fornecer aos estudantes uma experiência prática de ponta a ponta na construção de soluções corporativas modernas, aliando princípios consolidados de Engenharia de Software ao paradigma de interfaces declarativas reativas.

Neste projeto, a arquitetura foi desenhada para eliminar gargalos de hardware comuns em estações de trabalho de estudantes:
* **Ambiente de Desenvolvimento (Desktop Windows):** O código, a compilação local e a análise estática ocorrem no **Visual Studio Code (VS Code)**, um editor modular de baixo consumo de memória RAM (aproximadamente 300 MB a 500 MB), descartando ferramentas pesadas como o Android Studio e imagens de emuladores que demandam alta capacidade de processamento.
* **Plataforma de Execução (Web):** A interface é executada no **Google Chrome** por meio do **Flutter Web**. Nesta versão do roteiro, o produto final é uma aplicação Web acessada pelo navegador, e não um APK instalado em celular Android. Não é necessário emulador Android nem conexão USB. O código Dart poderá ser reaproveitado em uma etapa futura para configurar a plataforma Android, mas isso exigirá configuração adicional.
* **Banco de Dados (Nuvem):** A persistência de dados utiliza o **Cloud Firestore (Firebase)**, banco NoSQL baseado em documentos e coleções. Nesta implementação, a consulta é realizada por demanda (`get()`), e a tabela é atualizada após o cadastro ou quando o usuário aciona o botão de atualização. O código não implementa escuta contínua em tempo real (`snapshots()`).

### 1.2 Objetivos de Aprendizagem
Ao concluir este roteiro, a dupla de estudantes estará apta a:
1. Modelar entidades de negócio utilizando os recursos avançados de **Programação Orientada a Objetos (POO) em Dart**, tais como classes abstratas, encapsulamento por atributos privados (`_`), métodos assessores (`get` e `set`), *mixins* para reaproveitamento de código e construtores de fábrica (`factory`).
2. Implementar a camada de serviços assíncronos fundamentada no modelo de *event loop* do Dart, utilizando `Future`, `async` e `await` para que as operações de entrada e saída (I/O) na nuvem não bloqueiem a *thread* principal da interface gráfica.
3. Desenvolver uma interface Web responsiva com **Flutter** utilizando componentes Material 3 (`ThemeData`, `StatefulWidget`, `Card`, `TextField`, `ElevatedButton` e `DataTable`).
4. Configurar o Firebase e compreender a diferença entre arquivos de configuração do cliente e regras de segurança do banco de dados.
5. Aplicar o fluxo de trabalho colaborativo profissional no **Git/GitHub**, estruturando o versionamento em ramificações (*branches*) específicas de trabalho.

**Delimitação da atividade:** embora a disciplina seja Desenvolvimento de Aplicações Móveis e o Flutter seja multiplataforma, este roteiro executa especificamente a versão **Web**, no Google Chrome.

## 2. Softwares Necessários e Links Oficiais de Instalação (Windows 10 e 11)

Para padronizar o ambiente e assegurar a reprodutibilidade dos experimentos, todos os membros da turma devem utilizar o sistema operacional **Microsoft Windows (10 ou 11 de 64 bits)** com os seguintes pacotes oficiais instalados:

| Software / Ferramenta | Papel no Ambiente | Link Oficial de Instalação |
| :--- | :--- | :--- |
| **Visual Studio Code** | IDE desktop leve com editor de código e terminal integrado. | https://code.visualstudio.com/Download |
| **Git for Windows (64-bit)** | Sistema de controle de versão distribuído e terminal Git Bash. | https://git-scm.com/download/win |
| **Node.js LTS (Windows .msi)** | Ambiente de execução JavaScript e gerenciador npm. | https://nodejs.org/ |
| **Flutter SDK (Canal Stable)** | Framework de compilação, motor gráfico e SDK do Dart embutido. | https://docs.flutter.dev/get-started/install/windows/web |
| **Google Chrome** | Navegador desktop padronizado para execução e testes da aplicação. | https://www.google.com/chrome/ |
| **Firebase Console** | Painel em nuvem da Google para gerenciamento e inspeção do Firestore. | https://console.firebase.google.com/ |

## 3. Passo a Passo de Configuração do Ambiente no Windows

### 3.1 Instalação do Flutter SDK e Registro no PATH
1. Baixe o pacote comprimido (.zip) do Flutter SDK no link oficial indicado.
2. Crie uma pasta chamada `src` na raiz da unidade de disco principal (`C:\src`) e extraia o arquivo baixado nela. O caminho dos binários deve ficar rigorosamente como `C:\src\flutter\bin`.
   * *Atenção:* Nunca instale o SDK em pastas que exijam privilégios elevados de administrador ou que contenham espaços e caracteres especiais (como `C:\Arquivos de Programas`).
3. No menu Iniciar do Windows, pesquise por **variáveis de ambiente** e selecione a opção **Editar as variáveis de ambiente do sistema**.
4. Na janela aberta, clique no botão **Variáveis de Ambiente...** no canto inferior direito.
5. Na área superior denominada **Variáveis de usuário para [Seu Usuário]**, localize a variável **Path**, selecione-a e clique em **Editar**.
6. Clique no botão **Novo**, digite o caminho exato `C:\src\flutter\bin` e clique em **OK** em todas as caixas de diálogo abertas.
7. Feche e abra novamente o VS Code para que o terminal reconheça a alteração do `Path`.
8. No terminal, execute:

```powershell
# Exibe a versão do Flutter instalada.
flutter --version

# Verifica a instalação e aponta componentes ausentes ou mal configurados.
flutter doctor

# Lista os dispositivos de execução disponíveis; confirme que Chrome aparece.
flutter devices
```

O comando `flutter doctor` apresenta o diagnóstico do ambiente. Para este roteiro Web, confirme que o Google Chrome aparece entre os dispositivos disponíveis em `flutter devices`. Eventuais avisos relacionados a Android Studio ou ferramentas Android podem ser desconsiderados nesta atividade, pois a execução prevista é no navegador.

### 3.2 Configuração das Extensões no Visual Studio Code
1. Abra o Visual Studio Code.
2. Pressione o atalho de teclado `Ctrl + Shift + X` para acessar a aba lateral de **Extensões**.
3. No campo de busca, digite **Flutter** e selecione a extensão oficial desenvolvida pela equipe da Google/Dart Code.
4. Clique em **Instalar**. A extensão oficial da linguagem **Dart** será baixada e ativada automaticamente de forma integrada.

### 3.3 Inicialização do Projeto e Controle de Versão Git
Abra o terminal integrado do VS Code (`Ctrl + '`) ou o PowerShell e execute os seguintes comandos sequenciais para criar a estrutura do projeto e preparar o fluxo da dupla:

```powershell
# Acessa a raiz da unidade C:.
cd C:\

# Cria a estrutura inicial do projeto Flutter com o nome indicado.
flutter create app_uesb_academico

# Entra na pasta do projeto recém-criado.
cd app_uesb_academico

# Inicializa o repositório Git local nesta pasta.
git init

# Adiciona os arquivos atuais à área de preparação do Git.
git add .

# Registra a primeira versão do projeto no histórico local.
git commit -m "Commit inicial: Estrutura base da aplicacao"

# Define main como nome da branch principal.
git branch -M main

# Associa o repositório local ao repositório remoto criado no GitHub.
# Substitua o texto entre < > pela URL real. O repositório remoto deve estar vazio.
git remote add origin <URL_DO_REPOSITORIO_GITHUB>

# Envia a branch main ao GitHub e configura o rastreamento remoto.
git push -u origin main

# O arquivo pubspec.lock registra as versões exatas das dependências resolvidas.
# Mantenha-o versionado para que os integrantes usem as mesmas versões.

# Cria uma branch separada para a atividade da Semana 2.
git branch semana2

# Muda para a branch semana2; os próximos commits serão feitos nela.
git checkout semana2
```

## 4. Configuração do Google Firebase Firestore no Projeto

### 4.1 Criação do Banco de Dados no Console do Firebase

a. Acesse o [Firebase Console](https://console.firebase.google.com/) e efetue login com sua Conta Google.
b. Clique em **Adicionar projeto** (ou **Criar um projeto**).
c. No campo de identificação, defina um nome para o projeto, por exemplo `firebase-app-uesb`. O identificador final será exclusivo (ex.: `firebase-app-uesb-9a1b2`). Anote o **ID real do projeto**, pois ele será utilizado nos comandos seguintes.
d. A ativação do Google Analytics é opcional. Para esta atividade, pode ser desativada porque suas métricas não serão utilizadas. **Desativar o Analytics não é uma medida de prevenção de cobranças do Firestore**; são serviços e configurações distintos.
e. Clique em **Criar projeto** e aguarde o término do provisionamento.
f. No menu lateral, acesse **Criação → Firestore Database** e clique em **Criar banco de dados**.
g. Escolha a localização do servidor. Quando disponível, recomenda-se `southamerica-east1` (São Paulo), por estar na América do Sul. A localização do banco deve ser escolhida com atenção, pois não é possível alterá-la depois da criação.
h. Na etapa de regras de segurança, selecione **Iniciar no modo de produção**. Não selecione o modo de teste.
i. Clique em **Criar** e aguarde a criação do banco.

**Importante:** o modo de produção começa bloqueando as operações de leitura e gravação dos clientes. Na próxima seção, serão publicadas regras específicas para a coleção `alunos`, permitindo que o aplicativo didático funcione sem implementar autenticação. Essas regras abertas são exclusivamente para laboratório e não devem ser usadas em sistemas reais.

### 4.2 Publicação das Regras de Segurança do Firestore

Como o banco foi criado no **modo de produção**, as operações de leitura e gravação estão inicialmente bloqueadas. Antes de executar o aplicativo, publique as regras abaixo:

a. No Firebase Console, abra o projeto da atividade.
b. Acesse **Firestore Database → Regras (Rules)**.
c. Substitua o conteúdo inicial pelo código:

```javascript
// Define a versão da linguagem usada nas regras de segurança.
rules_version = '2';

// Inicia as regras do serviço Cloud Firestore.
service cloud.firestore {
  // Aplica as regras aos documentos do banco de dados do projeto.
  match /databases/{database}/documents {

    // Esta regra corresponde a cada documento da coleção "alunos".
    // {alunoId} representa o identificador individual de cada documento.
    match /alunos/{alunoId} {
      // read permite consultar; write permite criar, atualizar e excluir.
      // if true significa que a autorização é concedida sem autenticação.
      // ATENÇÃO: acesso aberto somente para esta atividade didática.
      allow read, write: if true;
    }

  }
}
```

d. Clique em **Publicar (Publish)**.
e. Aguarde a confirmação da publicação.

**Entenda a regra:**
- `read` autoriza consultas e leitura dos documentos.
- `write` autoriza criação, alteração e exclusão.
- `if true` permite essas operações sem autenticação.
- O caminho `/alunos/{alunoId}` limita a regra aos documentos da coleção `alunos`. Outras coleções não recebem autorização por esta regra.

**ATENÇÃO – Segurança:** essas regras não têm a expiração automática de 30 dias característica das regras temporárias do modo de teste. Porém, qualquer pessoa que consiga utilizar a configuração pública do aplicativo poderá ler, criar, alterar e excluir os documentos da coleção `alunos`. Não cadastre dados pessoais reais, notas reais ou informações sensíveis. Não publique uma aplicação com essas regras aberta na Internet como sistema de produção. Em uma aplicação real, implemente Firebase Authentication e regras que limitem cada usuário aos dados que pode acessar.

### 4.3 Instalação das CLIs e Vinculação Automática ao Flutter
Retorne ao terminal integrado do VS Code e execute os comandos abaixo para autenticar sua máquina e mapear as dependências do Firebase diretamente no código Dart:

```powershell
# Instala globalmente a ferramenta de linha de comando do Firebase.
# É necessário ter Node.js instalado para utilizar o npm.
npm install -g firebase-tools

# Abre a autenticação no navegador com a Conta Google vinculada ao projeto.
firebase login

# Instala globalmente o FlutterFire CLI por meio do gerenciador de pacotes Dart.
dart pub global activate flutterfire_cli

# Gera firebase_options.dart para o projeto Firebase informado.
# Substitua ID_REAL_DO_PROJETO pelo ID real do seu projeto.
# --platforms=web configura somente a plataforma Web usada neste roteiro.
flutterfire configure --project=ID_REAL_DO_PROJETO --platforms=web
```
*Instrução durante a execução do `flutterfire configure`:* como esta versão do projeto é Web, selecione **apenas `web`** quando a CLI solicitar as plataformas. Também é possível indicar a plataforma diretamente no comando com `--platforms=web`. O comando gerará automaticamente o arquivo `lib/firebase_options.dart`.

**Se o comando `flutterfire` não for reconhecido no Windows:** adicione o diretório abaixo à variável de ambiente `Path` do usuário e reinicie o terminal:

```text
# Pasta padrão onde o Dart instala executáveis globais no Windows.
# Adicione este caminho à variável de ambiente Path para localizar flutterfire.
%LOCALAPPDATA%\Pub\Cache\bin
```

Depois, teste com:

```powershell
# Confirma que o FlutterFire CLI está instalado e pode ser chamado pelo terminal.
flutterfire --version
```

**Acesso do segundo integrante ao projeto Firebase:** se ambos precisarem administrar o projeto pelo Console (por exemplo, consultar documentos ou publicar regras), o integrante que criou o projeto deverá adicionar o e-mail Google do colega em **Configurações do projeto → Usuários e permissões** e conceder somente o papel necessário para a atividade. Para um laboratório em dupla, o responsável pelo projeto pode conceder temporariamente o papel de **Editor** e removê-lo ao final. Não compartilhem senhas de contas Google. O segundo integrante também deverá receber o mesmo arquivo `firebase_options.dart` pelo repositório GitHub.

### 4.4 Proteção dos Arquivos do Projeto no Git

Abra o arquivo `.gitignore` na raiz do projeto e confira se as seguintes entradas estão presentes:

```gitignore
# Arquivo para variáveis locais/segredos que não devem ser enviados ao Git.
.env

# Pasta de configuração local do Firebase CLI.
.firebase/

# Pastas de compilação, ferramentas e cache, que podem ser recriadas.
build/
.dart_tool/
.pub-cache/
```

**Não adicione `lib/firebase_options.dart` ao `.gitignore`.** Esse arquivo é gerado pelo FlutterFire e contém identificadores e parâmetros de configuração necessários para inicializar o Firebase no aplicativo. Ele deve ser versionado no GitHub para que o segundo integrante da dupla consiga compilar e executar o projeto.

O arquivo `firebase_options.dart` não substitui regras de segurança. A proteção dos dados deve ser feita pelas regras do Firestore e, em aplicações reais, pela autenticação e autorização dos usuários. Não coloque senhas, chaves privadas ou credenciais administrativas no aplicativo Flutter.

### 4.5 Inclusão das Bibliotecas Oficiais no Projeto

Para evitar fixar versões antigas ou incompatíveis, adicione as dependências pelo terminal, na pasta raiz do projeto:

```powershell
# Adiciona a biblioteca principal de inicialização do Firebase ao projeto Flutter.
# O comando também atualiza a seção dependencies do pubspec.yaml.
flutter pub add firebase_core

# Adiciona a biblioteca que permite consultar e gravar dados no Cloud Firestore.
flutter pub add cloud_firestore
```

O comando `flutter pub add` seleciona versões compatíveis com o Flutter/Dart instalado e atualiza o `pubspec.yaml`. Em seguida, execute:

```powershell
# Resolve e baixa as dependências declaradas no pubspec.yaml.
# Atualiza o pubspec.lock com as versões efetivamente selecionadas.
flutter pub get
```

**Compatibilidade:** em 30/11/2026, a versão estável mais recente publicada do conjunto FlutterFire consultado é `firebase_core 5.2.0` e `cloud_firestore 7.2.0`, que exigem Flutter 3.44.0 ou superior e Dart 3.12.0 ou superior. Caso a turma utilize uma versão anterior do Flutter, o resolvedor poderá selecionar versões anteriores compatíveis. Para evitar diferenças entre os computadores, cada dupla deverá versionar o arquivo `pubspec.lock` no GitHub. Não exclua esse arquivo do repositório.

## 5. Implementação do Código-Fonte com Comentários Explicativos

**Como interpretar os comentários:** as linhas iniciadas por `//` ou `///` (Dart e regras do Firestore) e por `#` (PowerShell e `.gitignore`) são comentários. Elas explicam a finalidade dos comandos e não são executadas. Os alunos devem copiar os blocos completos; os comentários podem permanecer no código sem alterar seu funcionamento.

### 5.1 Modelagem com Programação Orientada a Objetos (`lib/models/aluno.dart`)
Crie a pasta `lib/models` e dentro dela o arquivo `aluno.dart`. Este arquivo exemplifica a aplicação prática dos conceitos fundamentais de POO:

```dart
// lib/models/aluno.dart

/// 1. CLASSE ABSTRATA:
/// Funciona como um contrato ou molde base da hierarquia de entidades.
/// Não pode ser instanciada diretamente por 'Pessoa()'.
/// Obriga a implementação ou herança por subclasses concretas.
abstract class Pessoa {
  /// Atributo privado indicado pelo prefixo underscore '_'.
  /// O modificador 'late' assegura ao compilador do Dart (com Sound Null Safety)
  /// que a variável será inicializada antes de seu primeiro uso real.
  // Campo privado que armazena a matrícula/identificador da pessoa.
  late int _id;

  /// Atributo público de instância: pode ser lido e alterado diretamente.
  // Nome da pessoa; String representa uma sequência de caracteres.
  String nome;

  /// Construtor posicional com atribuição automática direta ('this.nome').
  // Construtor: recebe nome e inicializa o atributo com this.nome.
  Pessoa(this.nome);

  /// GETTER: Método acessor que permite leitura do atributo privado '_id' por classes externas.
  // Getter: permite consultar _id sem expor diretamente o campo privado.
  int get id => _id;

  /// SETTER: Porta de controle de entrada para atribuição de valor.
  /// Contém barreira de validação para impedir dados inconsistentes no domínio da aplicação.
  // Setter: recebe um novo ID e aplica a regra de validação antes de guardar.
  set id(int novoId) {
    if (novoId > 0) {
      _id = novoId; // Atribuição autorizada
    } else {
      // Dispara exceção de argumento inválido, interrompendo o fluxo em caso de erro
      throw ArgumentError('O identificador deve ser estritamente positivo.');
    }
  }
}

/// 2. MIXIN:
/// Permite injetar atributos e métodos reutilizáveis em classes distintas
/// sem exigir herança múltipla (mecanismo não permitido na linguagem Dart).
mixin Ano {
  // Campo privado do mixin; late informa que será inicializado antes da leitura.
  late int _ano;

  // Getter que disponibiliza o ano armazenado.
  int get ano => _ano;

  // Setter que valida o ano letivo recebido.
  set ano(int novoAno) {
    if (novoAno >= 2020 && novoAno <= DateTime.now().year + 1) {
      _ano = novoAno;
    } else {
      throw ArgumentError('Ano letivo inválido (deve estar entre 2020 e o próximo ano).');
    }
  }
}

/// 3. SUBCLASSE CONCRETA:
/// 'extends Pessoa': Herda os atributos e regras de encapsulamento de Pessoa.
/// 'with Ano': Acopla as funcionalidades providas pelo mixin Ano.
// Aluno herda os recursos de Pessoa e incorpora os recursos do mixin Ano.
class Aluno extends Pessoa with Ano {
  // Armazena a primeira nota; double permite valores decimais.
  double nota1;
  // Armazena a segunda nota.
  double nota2;

  /// Construtor com parâmetros nomeados (envoltos por chaves '{ }'):
  /// 'required': Exige o fornecimento obrigatório do parâmetro no ato da instanciação.
  /// 'super(nome)': Encaminha o nome do aluno para o construtor da superclasse base (Pessoa).
  Aluno({
    required String nome,
    required int id,
    required int anoLetivo,
    this.nota1 = 0.0,
    this.nota2 = 0.0,
  // super(nome) chama o construtor da classe Pessoa e inicializa o nome.
  }) : super(nome) {
    // Inicializa os atributos protegidos acionando os respectivos Setters de validação
    this.id = id;
    ano = anoLetivo;
  }

  /// PROPRIEDADE CALCULADA (GETTER):
  /// Calcula a média aritmética simples sob demanda, sem duplicar dados em memória.
  // Getter calculado: retorna a média aritmética sem armazenar um campo extra.
  double get media => (nota1 + nota2) / 2;

  /// CONVERSÃO PARA MAP:
  /// Serializa a instância em um dicionário (Map<String, dynamic>).
  /// Este formato de chave/valor é a estrutura nativa de documentos aceita pelo Firestore NoSQL.
  // Converte o objeto em Map, estrutura chave/valor que o Firestore aceita.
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

  /// CONSTRUTOR FACTORY:
  /// Diferente dos construtores tradicionais, uma 'factory' pode retornar objetos
  /// preexistentes ou reconstruir instâncias a partir de fontes de dados externas.
  /// Aqui, ele extrai os campos do documento vindo da nuvem e remonta o objeto Aluno.
  // Factory que reconstrói um Aluno a partir dos dados de um documento Firestore.
  factory Aluno.fromMap(Map<String, dynamic> map) {
    return Aluno(
      // O operador '??' provê um valor de fallback caso o campo retorne nulo do banco
      // Lê nome; ?? usa 'Sem nome' se o campo estiver ausente ou nulo.
      nome: map['nome'] as String? ?? 'Sem nome',
      // Converte o ID numérico para int; ?? fornece 1 como valor alternativo.
      id: (map['id'] as num?)?.toInt() ?? 1,
      // Recupera o ano; se estiver ausente, usa o ano atual.
      anoLetivo: (map['ano'] as num?)?.toInt() ?? DateTime.now().year,
      // Converte a nota para double; usa zero se o campo não existir.
      nota1: (map['nota1'] as num?)?.toDouble() ?? 0.0,
      // Recupera a segunda nota com a mesma regra de conversão.
      nota2: (map['nota2'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
```

### 5.2 Camada de Acesso a Dados (`lib/services/database_service.dart`)

Crie a pasta `lib/services` e, dentro dela, o arquivo `database_service.dart`. O serviço separa as operações de banco de dados da interface. O Singleton garante que a aplicação reutilize a mesma instância desta classe; ele **não cria um pool de conexões nem é requisito para o Firestore**, cuja instância é obtida por `FirebaseFirestore.instance`.

O método de cadastro utiliza uma transação para verificar se a matrícula já existe antes de gravar o documento.

```dart
// lib/services/database_service.dart
// Importa as classes necessárias para consultar e gravar dados no Cloud Firestore.
import 'package:cloud_firestore/cloud_firestore.dart';
// Importa a classe Aluno para converter documentos em objetos Dart e vice-versa.
import '../models/aluno.dart';

// Serviço que concentra o acesso ao banco, separando persistência da interface.
class DatabaseService {
  // Cria uma única instância do serviço durante a execução (padrão Singleton).
  static final DatabaseService _instancia = DatabaseService._interno();
  // Obtém a instância padrão do cliente Firestore já inicializado no main.dart.
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Construtor privado: impede que outras classes criem instâncias diretamente.
  DatabaseService._interno();

  // O construtor factory sempre devolve a instância única criada acima.
  factory DatabaseService() => _instancia;

  // Getter que referencia a coleção 'alunos'; cada documento contém campos em formato Map.
  CollectionReference<Map<String, dynamic>> get _alunosRef =>
      _firestore.collection('alunos');

  // Método assíncrono que grava um aluno; Future<void> indica que não retorna um valor.
  Future<void> salvarAluno(Aluno aluno) async {
    // Usa a matrícula convertida para texto como ID do documento no Firestore.
    final documento = _alunosRef.doc(aluno.id.toString());

    try {
      // Inicia uma transação para consultar e gravar de forma coordenada.
      await _firestore.runTransaction((transacao) async {
        // Consulta se já existe um documento com a matrícula informada.
        final existente = await transacao.get(documento);

        // Se existir, interrompe o cadastro para evitar sobrescrever outro aluno.
        if (existente.exists) {
          // Lança um erro específico que será apresentado à interface.
          throw StateError('Já existe um aluno com essa matrícula.');
        }

        // Se não existir, grava os dados do aluno convertidos para Map.
        transacao.set(documento, aluno.toMap());
      });
    // Captura erros ocorridos durante a transação.
    } catch (e) {
      // Reenvia o erro de matrícula duplicada sem alterar seu tipo.
      if (e is StateError) rethrow;
      // Converte outras falhas em uma mensagem de erro mais descritiva.
      throw Exception('Falha ao gravar no Firestore: $e');
    }
  }

  // Consulta a coleção e devolve uma lista de objetos Aluno.
  Future<List<Aluno>> listarAlunos() async {
    try {
      // get() busca os documentos existentes neste momento; não mantém escuta em tempo real.
      final consulta = await _alunosRef.get();

      // map percorre cada documento retornado pela consulta.
      return consulta.docs.map((doc) {
        // doc.data() fornece os campos do documento e fromMap cria o objeto Aluno.
        return Aluno.fromMap(doc.data());
      // toList transforma o resultado de map em uma List<Aluno>.
      }).toList();
    } catch (e) {
      throw Exception('Falha ao consultar o Firestore: $e');
    }
  }
}
```

**Observação:** a transação evita que um cadastro normal substitua silenciosamente uma matrícula já existente. Em sistemas maiores, também é necessário planejar autorização, concorrência e validação dos dados no servidor.

### 5.3 Interface Gráfica Declarativa Reativa (`lib/main.dart`)

Substitua o conteúdo de `lib/main.dart` pelo código abaixo. A tela contém cadastro e consulta de alunos. As notas são obrigatórias, aceitam ponto ou vírgula como separador decimal e devem estar entre 0 e 10. A matrícula não pode ser repetida.

```dart
// lib/main.dart
// Importa os componentes visuais Material usados na construção da interface.
import 'package:flutter/material.dart';
// Importa o núcleo do Firebase para inicializar os serviços do projeto.
import 'package:firebase_core/firebase_core.dart';
// Importa as configurações geradas pelo FlutterFire para conectar ao projeto correto.
import 'firebase_options.dart';
// Importa a classe que representa os dados de um aluno.
import 'models/aluno.dart';
// Importa o serviço responsável pelas operações no Firestore.
import 'services/database_service.dart';

// Ponto de entrada do aplicativo; async permite aguardar tarefas assíncronas.
void main() async {
  // Prepara a ligação entre Flutter e plugins antes de inicializar o Firebase.
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o Firebase com as opções da plataforma atual (neste roteiro, Web).
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Inicia a interface a partir do widget raiz AppAcademico.
  runApp(const AppAcademico());
}

// Widget raiz sem estado mutável: configura tema e tela inicial.
class AppAcademico extends StatelessWidget {
  const AppAcademico({super.key});

  @override
  // build descreve os elementos visuais que o Flutter deve apresentar.
  Widget build(BuildContext context) {
    // MaterialApp oferece tema, navegação e estrutura geral do aplicativo.
    return MaterialApp(
      // Define o título da aplicação.
      title: 'UESB Acadêmico',
      // Oculta a faixa de modo de depuração.
      debugShowCheckedModeBanner: false,
      // Define o tema visual global e ativa componentes Material 3.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      // Define a tela principal como página inicial.
      home: const TelaPrincipal(),
    );
  }
}

// StatefulWidget permite que a tela mude conforme os dados e ações do usuário.
class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  // Cria o objeto State que guardará os dados mutáveis da tela.
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

// State contém controladores, lista de alunos e métodos de interação.
class _TelaPrincipalState extends State<TelaPrincipal> {
  // Obtém o serviço que comunica a interface com o Firestore.
  final _dbService = DatabaseService();

  // Controla o texto digitado no campo Nome.
  final _nomeController = TextEditingController();
  // Controla o texto digitado no campo Matrícula/ID.
  final _idController = TextEditingController();
  // Controla o texto digitado no campo Nota 1.
  final _nota1Controller = TextEditingController();
  // Controla o texto digitado no campo Nota 2.
  final _nota2Controller = TextEditingController();

  // Lista local usada para preencher as linhas da tabela.
  List<Aluno> _listaAlunos = [];
  // Indica se a consulta está em andamento e controla o indicador visual.
  bool _carregando = false;
  // Indica se a gravação está em andamento e evita cliques repetidos.
  bool _salvando = false;

  @override
  // Executado uma vez quando a tela é criada.
  void initState() {
    super.initState();
    // Busca os registros existentes assim que a tela abre.
    _atualizarLista();
  }

  @override
  // Executado quando a tela é descartada; libera os controladores.
  void dispose() {
    // Libera os recursos usados pelo campo Nome.
    _nomeController.dispose();
    // Libera os recursos usados pelo campo Matrícula.
    _idController.dispose();
    // Libera os recursos usados pelo campo Nota 1.
    _nota1Controller.dispose();
    // Libera os recursos usados pelo campo Nota 2.
    _nota2Controller.dispose();
    super.dispose();
  }

  // Busca os dados no Firestore e atualiza a tabela da interface.
  Future<void> _atualizarLista() async {
    // mounted verifica se a tela ainda existe; evita setState após ela ser fechada.
    if (!mounted) return;
    // setState informa ao Flutter que o estado mudou e a tela deve ser redesenhada.
    setState(() => _carregando = true);

    try {
      // Aguarda a consulta ao banco e recebe a lista de alunos.
      final alunos = await _dbService.listarAlunos();
      if (!mounted) return;
      // Atualiza a lista local e solicita uma nova renderização.
      setState(() => _listaAlunos = alunos);
    // Trata falhas de conexão, permissão ou leitura do banco.
    } catch (e) {
      if (!mounted) return;
      // Exibe uma mensagem temporária na parte inferior da tela.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Falha ao obter dados: $e')),
      );
    // finally executa mesmo se houver erro; encerra o indicador de carregamento.
    } finally {
      if (mounted) {
        setState(() => _carregando = false);
      }
    }
  }

  // Valida os campos, cria o objeto Aluno e solicita sua gravação.
  Future<void> _cadastrar() async {
    // Ignora um novo clique se já existir uma gravação em andamento.
    if (_salvando) return;

    // Lê o nome digitado e remove espaços no início e no fim.
    final nome = _nomeController.text.trim();
    // Converte a matrícula em inteiro; tryParse retorna null se o texto for inválido.
    final id = int.tryParse(_idController.text.trim());

    // Converte a primeira nota em decimal; replaceAll permite usar vírgula ou ponto.
    final n1 = double.tryParse(
      _nota1Controller.text.trim().replaceAll(',', '.'),
    );
    // Converte a segunda nota em decimal.
    final n2 = double.tryParse(
      _nota2Controller.text.trim().replaceAll(',', '.'),
    );

    // Verifica se as duas notas são números finitos dentro do intervalo de 0 a 10.
    final notasValidas = n1 != null &&
        n2 != null &&
        n1.isFinite &&
        n2.isFinite &&
        n1 >= 0 &&
        n1 <= 10 &&
        n2 >= 0 &&
        n2 <= 10;

    // Impede o cadastro se nome, matrícula ou notas não forem válidos.
    if (nome.isEmpty || id == null || id <= 0 || !notasValidas ||
        n1 == null || n2 == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Informe nome, matrícula positiva e notas válidas entre 0 e 10.',
          ),
        ),
      );
      return;
    }

    // Atualiza a tela para desabilitar o botão durante a gravação.
    setState(() => _salvando = true);

    try {
      // Cria um objeto Aluno usando os dados validados do formulário.
      final novoAluno = Aluno(
        nome: nome,
        id: id,
        // Registra automaticamente o ano atual do computador.
        anoLetivo: DateTime.now().year,
        nota1: n1,
        nota2: n2,
      );

      // Aguarda a gravação no Firestore antes de limpar o formulário.
      await _dbService.salvarAluno(novoAluno);
      if (!mounted) return;

      // Limpa o campo Nome após o cadastro bem-sucedido.
      _nomeController.clear();
      // Limpa o campo Matrícula.
      _idController.clear();
      // Limpa o campo Nota 1.
      _nota1Controller.clear();
      // Limpa o campo Nota 2.
      _nota2Controller.clear();

      // Atualiza a tabela para incluir o aluno recém-cadastrado.
      await _atualizarLista();
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Aluno gravado com sucesso no Firebase!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Não foi possível cadastrar: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _salvando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold fornece a estrutura da tela: barra superior e área de conteúdo.
    return Scaffold(
      // Cria a barra superior com o título do aplicativo.
      appBar: AppBar(
        title: const Text('UESB - Cadastro e Consulta de Alunos'),
        centerTitle: true,
      ),
      // Permite rolar a página caso o conteúdo seja maior que a janela.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Card agrupa os campos do formulário em um painel visual.
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Formulário de Cadastro',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // TextField cria um campo de entrada de dados.
                    TextField(
                      // Liga o campo ao controlador que armazena a matrícula digitada.
                      controller: _idController,
                      // Solicita ao navegador/teclado uma entrada numérica.
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        // Texto de orientação exibido no campo quando está vazio.
                        labelText: 'Matrícula / ID',
                        // Desenha uma borda ao redor do campo.
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      // Liga o campo ao controlador do nome.
                      controller: _nomeController,
                      // Sugere iniciar cada palavra com letra maiúscula.
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Nome Completo',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            // Liga o campo à variável que lê a primeira nota.
                      controller: _nota1Controller,
                            keyboardType:
                                const TextInputType.numberWithOptions(
                              // Solicita teclado numérico que permita casas decimais.
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Nota 1 (0 a 10)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            // Liga o campo à variável que lê a segunda nota.
                      controller: _nota2Controller,
                            keyboardType:
                                const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Nota 2 (0 a 10)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Botão que inicia o cadastro; fica desabilitado enquanto salva.
                    ElevatedButton.icon(
                      // null desativa o botão; caso contrário, executa _cadastrar ao clicar.
                      onPressed: _salvando ? null : _cadastrar,
                      // Exibe o ícone de envio para a nuvem.
                      icon: const Icon(Icons.cloud_upload),
                      label: Text(
                        _salvando ? 'Salvando...' : 'Salvar no Firebase',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Flexible(
                  child: Text(
                    'Alunos Registrados no Firestore',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _carregando ? null : _atualizarLista,
                  icon: const Icon(Icons.refresh),
                  tooltip: 'Atualizar tabela',
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Mostra um indicador enquanto o aplicativo consulta o banco.
            if (_carregando)
              const Center(child: CircularProgressIndicator())
            // Se a consulta terminou e não há alunos, apresenta uma mensagem.
            else if (_listaAlunos.isEmpty)
              const Center(
                child: Text('Nenhum aluno registrado no banco de dados.'),
              )
            else
              // Permite rolar horizontalmente a tabela em telas estreitas.
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                // DataTable apresenta os registros em linhas e colunas.
                child: DataTable(
                  // Define os títulos das colunas da tabela.
                  columns: const [
                    // Primeira coluna: identificador do aluno.
                    DataColumn(label: Text('Matrícula')),
                    // Segunda coluna: nome do aluno.
                    DataColumn(label: Text('Nome')),
                    // Terceira coluna: primeira nota.
                    DataColumn(label: Text('Nota 1')),
                    // Quarta coluna: segunda nota.
                    DataColumn(label: Text('Nota 2')),
                    // Quinta coluna: média calculada.
                    DataColumn(label: Text('Média Final')),
                  ],
                  // Cria uma linha da tabela para cada aluno da lista.
                  rows: _listaAlunos.map((aluno) {
                    return DataRow(
                      cells: [
                        DataCell(Text(aluno.id.toString())),
                        DataCell(Text(aluno.nome)),
                        DataCell(Text(aluno.nota1.toStringAsFixed(1))),
                        DataCell(Text(aluno.nota2.toStringAsFixed(1))),
                        DataCell(
                          Text(
                            aluno.media.toStringAsFixed(1),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: aluno.media >= 7
                                  ? Colors.green
                                  : Colors.red,
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
```

**Observações sobre o funcionamento:**
- A lista é carregada quando a tela é aberta.
- Depois de um cadastro bem-sucedido, a lista é consultada novamente.
- O botão de atualização permite buscar os dados novamente.
- A consulta utiliza `get()`; portanto, não é uma escuta contínua em tempo real.
- A matrícula é usada como identificador do documento. Se já existir, o cadastro será recusado em vez de substituir o aluno anterior.
- O ano letivo é preenchido automaticamente com o ano corrente.
- Os controladores são liberados no método `dispose()`, e as atualizações assíncronas verificam se a tela ainda está montada.

### 5.4 Testes Automatizados de Unidade (`test/aluno_test.dart`)

Na pasta `test`, crie o arquivo `aluno_test.dart`. Os testes abaixo verificam o cálculo da média, as validações da classe e a conversão entre objeto e `Map`, sem precisar acessar o Firebase.

```dart
// test/aluno_test.dart
// Importa as funções de teste: group, test e expect.
import 'package:flutter_test/flutter_test.dart';
// Importa a classe Aluno a ser testada; o nome do pacote vem do pubspec.yaml.
import 'package:app_uesb_academico/models/aluno.dart';

// Ponto de entrada da suíte de testes; o Flutter executa este método.
void main() {
  // group organiza testes relacionados à mesma classe.
  group('Testes da classe Aluno', () {
    // Verifica se a média de 8 e 6 é igual a 7.
    test('Calcula corretamente a média aritmética', () {
      final aluno = Aluno(
        nome: 'Lucas',
        id: 1,
        anoLetivo: DateTime.now().year,
        nota1: 8.0,
        nota2: 6.0,
      );

      // expect compara o resultado real com o valor esperado.
      expect(aluno.media, 7.0);
    });

    // Verifica se a classe rejeita identificadores inválidos.
    test('Rejeita matrícula menor ou igual a zero', () {
      expect(
        () => Aluno(
          nome: 'Ana',
          id: -1,
          anoLetivo: DateTime.now().year,
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    // Verifica se o ano letivo fora do intervalo gera uma exceção.
    test('Rejeita ano letivo fora do intervalo definido', () {
      expect(
        () => Aluno(
          nome: 'Ana',
          id: 2,
          anoLetivo: 2010,
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    // Verifica a conversão do objeto para Map e a reconstrução do objeto.
    test('Serializa e reconstrói os dados do aluno', () {
      final original = Aluno(
        nome: 'Carla',
        id: 15,
        anoLetivo: DateTime.now().year,
        nota1: 9.0,
        nota2: 10.0,
      );

      // Converte o aluno em um mapa de chave/valor.
      final mapa = original.toMap();
      // Cria outro aluno a partir dos dados do mapa.
      final reconstruido = Aluno.fromMap(mapa);

      // Confere se o nome foi preservado na conversão.
      expect(reconstruido.nome, 'Carla');
      expect(reconstruido.id, 15);
      expect(reconstruido.ano, DateTime.now().year);
      expect(reconstruido.media, 9.5);
    });
  });
}
```

**Atenção ao nome do pacote:** o import `package:app_uesb_academico/...` corresponde ao nome criado no comando `flutter create app_uesb_academico`. Se a dupla alterar o nome do projeto, deverá ajustar o import de acordo com o campo `name:` do arquivo `pubspec.yaml`.

Os testes unitários não verificam a conexão com o Firestore. A gravação e a consulta na nuvem serão verificadas manualmente na seção 7.

## 6. Execução e Testes no Google Chrome com Hot Reload

### 6.1 Executando os Testes Unitários no Terminal
Antes de abrir a aplicação na web, execute no terminal integrado do VS Code:
```powershell
# Executa todos os testes automatizados encontrados na pasta test/.
flutter test
```
A saída deverá indicar `All tests passed!`, comprovando a integridade das regras testadas na classe de modelo. Se ocorrer erro no import `package:app_uesb_academico/...`, confira o nome do pacote no `pubspec.yaml`.

### 6.2 Inicializando o Aplicativo no Google Chrome
Para iniciar o aplicativo no navegador padronizado, execute:
```powershell
# Compila e inicia o aplicativo no Google Chrome.
# -d significa device (dispositivo de destino); chrome seleciona o navegador.
flutter run -d chrome
```
*Comportamento esperado:* O Flutter compilará os artefatos Web e abrirá automaticamente uma nova janela dedicada do **Google Chrome** apontando para um endereço local (ex.: `http://localhost:port`).

### 6.3 Utilizando o Hot Reload no VS Code
O grande diferencial de produtividade do ecossistema Flutter é a capacidade de realizar modificações no código sem reiniciar todo o programa:
1. Com a aplicação rodando no Chrome e o terminal ativo no VS Code, abra o arquivo `lib/main.dart`.
2. Modifique a cor principal da aplicação na linha 36: troque `seedColor: Colors.teal` por `seedColor: Colors.indigo`.
3. Pressione a tecla **`r`** minúscula diretamente no terminal do VS Code.
4. Observe que a interface no Google Chrome mudará de cor quase que instantaneamente, **sem recarregar a aba e sem perder os dados já preenchidos nos campos de texto** (*Hot Reload com preservação de estado*).
5. Caso faça uma alteração estrutural no método `main()` ou em variáveis globais, pressione a tecla **`R`** maiúscula para executar um *Hot Restart*.

---

## 7. Validação no Firebase Console e Envio da Atividade em Dupla

### 7.1 Verificação dos Dados no Firebase Console
1. Com a aplicação aberta no Google Chrome, preencha o formulário cadastrando um aluno de teste (ex.: Matrícula: `1001`, Nome: `Estudante UESB`, Nota 1: `8.5`, Nota 2: `7.5`) e clique em **Salvar no Firebase**.
2. Acesse o painel do [Firebase Console](https://console.firebase.google.com/), entre no projeto `firebase-app-uesb` e abra a aba **Firestore Database**.
3. Confirme que a coleção `alunos` foi criada automaticamente e que o documento de ID `1001` contém os campos `nome`, `ano`, `nota1`, `nota2` e `media` gravados com exatidão.

### 7.2 Reprodução do Projeto pelo Segundo Integrante

Antes da entrega, o segundo integrante deverá clonar o repositório em outro computador e testar a aplicação. Como `lib/firebase_options.dart` e `pubspec.lock` devem estar versionados, o projeto terá os arquivos de configuração necessários para resolver as dependências e inicializar o Firebase.

No computador do segundo integrante, executar na pasta do projeto:

```powershell
# Clona o repositório remoto e já seleciona a branch semana2.
# Substitua pelo endereço real do repositório da dupla.
git clone -b semana2 <URL_DO_REPOSITORIO_GITHUB>

# Entra na pasta criada pelo comando git clone.
cd app_uesb_academico

# Baixa e resolve as dependências declaradas no projeto.
flutter pub get

# Executa os testes para verificar o funcionamento das classes.
flutter test

# Abre a aplicação no Chrome para testar em outro computador.
flutter run -d chrome
```

O segundo integrante deverá conseguir consultar e cadastrar registros no mesmo projeto Firestore, desde que o arquivo `firebase_options.dart` corresponda ao projeto correto e as regras tenham sido publicadas. Para acessar o Console e administrar o projeto, também precisará das permissões concedidas pelo responsável.

### 7.3 Solução de Problemas Frequentes

| Mensagem ou situação | Possível causa | O que verificar |
|---|---|---|
| `flutter` não é reconhecido | Flutter SDK não está no `Path` ou terminal não foi reiniciado | Conferir `C:\src\flutter\bin` no `Path` e reabrir o terminal |
| `flutterfire` não é reconhecido | Diretório de executáveis Pub não está no `Path` | Adicionar `%LOCALAPPDATA%\Pub\Cache\bin` ao `Path` |
| `No Firebase App '[DEFAULT]' has been created` | Firebase não foi inicializado corretamente | Conferir `main()` e o arquivo `firebase_options.dart` |
| `permission-denied` | Regras não publicadas, caminho incorreto ou regras restritivas | Conferir Firestore → Regras e o caminho `alunos/{alunoId}` |
| `firebase_options.dart` não encontrado | Arquivo não foi gerado ou foi removido do repositório | Executar `flutterfire configure --project=ID_DO_PROJETO --platforms=web` e confirmar que o arquivo está no Git |
| O segundo integrante vê outro banco | Arquivo de configuração aponta para outro projeto | Conferir o ID do projeto selecionado no FlutterFire |
| `git push` é rejeitado | Repositório remoto foi criado com README ou outro commit | Criar repositório vazio ou integrar os históricos Git antes do envio |
| A matrícula já existe | Já há documento com o mesmo ID na coleção `alunos` | Utilizar outra matrícula ou consultar o registro existente |

**Importante:** como o roteiro utiliza regras abertas para a coleção `alunos`, uma mensagem `permission-denied` não deve ser resolvida abrindo permissões indiscriminadamente para todo o banco. Primeiro confira se as regras foram publicadas, se o caminho da coleção está correto e se o aplicativo está apontando para o projeto esperado.

### 7.4 Submissão da Atividade no GitHub
Para finalizar o ciclo de trabalho em equipe, a dupla deve submeter a ramificação da semana para o repositório compartilhado:

```powershell
# Adiciona à área de preparação todas as alterações feitas no projeto.
git add .

# Cria um commit, registrando um ponto de controle no histórico do Git.
git commit -m "Semana 2: Integracao completa Flutter Web e Firebase Firestore"

# Envia os commits da branch semana2 para o repositório remoto do GitHub.
git push origin semana2
```

### 7.5 Postagem no AVA / Moodle da UESB
Um dos integrantes da dupla deve acessar o ambiente virtual de aprendizagem (AVA/Moodle), localizar a atividade **Semana 2 — Prática Integrada** e submeter:
* O link direto da branch no repositório público do GitHub (ex.: a URL correspondente a `.../tree/semana2`).
* Os nomes completos dos dois integrantes da dupla e respectivos números de matrícula.
