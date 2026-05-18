 // 1.	Crie uma classe que represente as entidades Map//
class Cliente {

  // Com este código abaixo, (final) garente o objeto criado com dados da API, não podendo ser alterados por outro lugar do sistema.//
  final String id;
  final String nome;
  final String email;

  // Construtor padrão, serve para criar um objeto informando os parâmetros manualmente.//
  Cliente( {required this.id, required this.nome, required this.email});

  //Construtor nome comum para mapear os dados.
  //Aqui começa uma listagem "nova", Dart abre o mapa recebido, caça a chave, exemplo 'id_cliente'e joga direto para variável id da classe.//
  // (:) com dois pontos servirá para iniciar as variáveis final antes que o corpo do contrutor comece a rodar.//
  Cliente.fromMap(Map<String, dynamic> map)
  : id = map['id_cliente'],
  nome = map['nome'],
  email = map['email'];
  
  @override // Este código é responsavél a sobrescrever o método para ditar exatamente como os dados devem se comportar quando forem exibidos.//
  String toString() => 'Cliente(nome: $nome)';
}
class Pagamento {
  final String metodo;
  final int parcelas;
  final bool confirmado;

  Pagamento({required this.metodo, required this.parcelas, required this.confirmado,});

  Pagamento.fromMap(Map<String,dynamic>map)
  : metodo = map['metodo'],
  parcelas = map['parcelas'],
  confirmado = map['confirmado'];
}

class ItemProdutos {
  final String idProduto;
  final String nome;
  final double precoUnitario;
  final int quantidade;

  ItemProdutos({
    required this.idProduto,
    required this.nome,
    required this.precoUnitario,
    required this.quantidade,
  });

ItemProdutos.fromMap(Map<String, dynamic> map)
: idProduto = map ['id_produto'],
nome = map['nome'],
precoUnitario = (map['preco_unitario'] as num).toDouble(), 
//Desta forma (as num) estou pedindo que aceite tanto o números inteiros "int" e decimais "double".//
//".toDouble" é responsável para fazer a conversão final para o decimal de fato.//
quantidade = map['quantidade'];

//Cálculo real: Multiplica o valor unitário pela quantidade de itens//
double get valorTotalItem => precoUnitario * quantidade;

  @override
  String toString() {
    final uni = precoUnitario.toStringAsFixed(2);//<-Garente duas casas decimais//
    final total = valorTotalItem.toStringAsFixed(2);
//Retorna o texto formatado com preço unitário e o subtotal acumulado
   return'$nome (x$quantidade)[Unitário: R\$ $uni | Total Soma do Item: R\$ $total]';
   }
}

  class Pedido {
    final String id;
    final DateTime dataCriacao;
    final String status;
    final Cliente cliente;
    final Pagamento pagamento;
    final List<ItemProdutos> itens;

    Pedido({
      required this.id,
      required this.dataCriacao,
      required this.status,
      required this.cliente,
      required this.pagamento,
      required this.itens,
    });

    //Construtor nomeado comum processando sub-estruturas e Listas//
  Pedido.fromMap(Map<String, dynamic> map)
  : id = map['id_pedido'],
  dataCriacao = DateTime.parse(map['data_criacao']),
  status = map['status'],
  cliente = Cliente.fromMap(map['cliente']),
  pagamento = Pagamento.fromMap(map['pagamento']),
  //Aqui abaixo "map['itens'] vem da API como uma lista genérica"//
  //Com (as List) estou informando Dart que é se trata de uma lista.//
  //O uso (.map()) ele transforma a lista mapeada, convertendo cada elemento de um tipo (Map) para outro tipo (ItemProdutos)//
  //Com (.toList()) estou pedindo para voltar em uma lista organizada do Dart.//
  itens = (map ['itens'] as List).map((item)=> ItemProdutos.fromMap(item)).toList();

  //Cálculo real: Aqui o "get" soma os subtotais de todos os itens da lista.//
  double get valorTotalPedido {
    double soma = 0.0;
    for (var item in itens){
      soma += item.valorTotalItem; 
    }
    return soma;
    //
  }  
  }
  //2.	Converta sua lista de map em uma lista de objetos
  void main() {
    //Conversão utilizando o contrutor nomeado tradicional//
    //Aqui estou pegando a listaPedidos, que estão no mapa bruto pela API, e utilizando (.map()) para rodar o construtor Pedido.fromMap//
    //...em cada um deles. buscando o resultado final a coversão em objetos limpos.//
    final List<Pedido> pedidosObjetos = listaPedidos.map((mapPedido) => Pedido.fromMap(mapPedido)).toList();
    
    //3.	Utilize o print para testar se sua conversão deu certo.//
    print('---RESULTADO DA CONVERSÃO TRADICIONAL ---');
    print('Total de pedidos processados: ${pedidosObjetos.length}\n');

    for( var pedido in pedidosObjetos){
      print('Pedido ID: ${pedido.id}');
      print('Status: ${pedido.status}');
      print('Data: ${pedido.dataCriacao}');
      print('Cliente: ${pedido.cliente.nome} (${pedido.cliente.email})');
      print('Pagamento: ${pedido.pagamento.metodo} - Parcelas: ${pedido.pagamento.parcelas}');
      print('Itens: ${pedido.itens}');
      print('TOTAL DA COMPRA: R\$ ${pedido.valorTotalPedido.toStringAsFixed(2)}');
      print('-' * 18); // Linha divisória no terminal//
      
    }
  }
//Dados originais//
final listaPedidos = [
  {
    "id_pedido": "REQ-9872",
    "data_criacao": "2026-05-14T10:00:00Z",
    "status": "processando",
    "cliente": {
      "id_cliente": "USR-441",
      "nome": "Ana Silva",
      "email": "ana.silva@email.com",
    },
    "pagamento": {
      "metodo": "cartao_credito",
      "parcelas": 3,
      "confirmado": true,
    },
    "itens": [
      {
        "id_produto": "PROD-001",
        "nome": "Teclado Mecânico RGB",
        "preco_unitario": 349.90,
        "quantidade": 1,
      },

      {
        "id_produto": "PROD-012",
        "nome": "Mouse Pad Extendido",
        "preco_unitario": 89.90,
        "quantidade": 2,
      },
    ],
  },
  {
    "id_pedido": "REQ-9873",
    "data_criacao": "2026-05-14T10:15:00Z",
    "status": "entregue",
    "cliente": {
      "id_cliente": "USR-102",
      "nome": "Carlos Souza",
      "email": "carlos.s@email.com",
    },
    "pagamento": {"metodo": "pix", "parcelas": 1, "confirmado": true},
    "itens": [
      {
        "id_produto": "PROD-055",
        "nome": "Fone de Ouvido Bluetooth",
        "preco_unitario": 199.00,
        "quantidade": 1,
      },
    ],
  },
];
