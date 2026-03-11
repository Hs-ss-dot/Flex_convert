class MoedaModel {
  final String nome;
  final String codigo;
  final String simbolo;
  final String bandeira;
  final double taxaParaDolar;

  const MoedaModel({
    required this.nome,
    required this.codigo,
    required this.simbolo,
    required this.bandeira,
    required this.taxaParaDolar,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is MoedaModel && other.codigo == codigo);

  @override
  int get hashCode => codigo.hashCode;
}

// ─────────────────────────────────────────────────────────────────────────────
// Dados mockados — taxas aproximadas (referência estática)
// ─────────────────────────────────────────────────────────────────────────────
const List<MoedaModel> moedas = [
  MoedaModel(
    nome: 'Real Brasileiro',
    codigo: 'BRL',
    simbolo: 'R\$',
    bandeira: '🇧🇷',
    taxaParaDolar: 5.40, // R$ 5,40 = US$ 1,00
  ),
  MoedaModel(
    nome: 'Dólar Americano',
    codigo: 'USD',
    simbolo: '\$',
    bandeira: '🇺🇸',
    taxaParaDolar: 1.00, // âncora
  ),
  MoedaModel(
    nome: 'Euro',
    codigo: 'EUR',
    simbolo: '€',
    bandeira: '🇪🇺',
    taxaParaDolar: 0.92, // € 0,92 = US$ 1,00
  ),
  MoedaModel(
    nome: 'Bitcoin',
    codigo: 'BTC',
    simbolo: '₿',
    bandeira: '🪙',
    taxaParaDolar: 0.000015, // 0.000015 BTC = US$ 1,00
  ),
];
