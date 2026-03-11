import 'package:flutter/material.dart';
import 'moeda_model.dart';

void main() {
  runApp(const FlexConvertApp());
}

class FlexConvertApp extends StatelessWidget {
  const FlexConvertApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlexConvert',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const ConversorPage(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Página principal — StatefulWidget
// ─────────────────────────────────────────────────────────────────────────────
class ConversorPage extends StatefulWidget {
  const ConversorPage({super.key});

  @override
  State<ConversorPage> createState() => _ConversorPageState();
}

class _ConversorPageState extends State<ConversorPage> {
  // Moeda de origem e destino selecionadas
  MoedaModel _moedaOrigem  = moedas[0]; // Real (BRL)
  MoedaModel _moedaDestino = moedas[1]; // Dólar (USD)

  // Controlador do campo de entrada
  final TextEditingController _controller = TextEditingController();

  // Resultado da conversão
  double _resultado = 0.0;

  // ── Lógica de conversão: Origem → USD → Destino ──────────────────────────
  void _converter(String valor) {
    final double? entrada = double.tryParse(valor.replaceAll(',', '.'));
    if (entrada == null) {
      setState(() => _resultado = 0.0);
      return;
    }

    // 1. Converte valor de origem para USD (âncora)
    final double emDolar = entrada / _moedaOrigem.taxaParaDolar;

    // 2. Converte USD para a moeda de destino
    final double convertido = emDolar * _moedaDestino.taxaParaDolar;

    setState(() => _resultado = convertido);
  }

  // ── Troca origem ↔ destino ────────────────────────────────────────────────
  void _trocarMoedas() {
    setState(() {
      final temp    = _moedaOrigem;
      _moedaOrigem  = _moedaDestino;
      _moedaDestino = temp;
      _converter(_controller.text);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cor = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),

      // ── AppBar ──────────────────────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.currency_exchange, size: 24),
            SizedBox(width: 10),
            Text(
              'FlexConvert',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
          ],
        ),
        elevation: 4,
        shadowColor: Colors.black38,
      ),

      // ── Body ────────────────────────────────────────────────────────────
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // ── Card de conversão ────────────────────────────────────────
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  )
                ],
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Moeda de ORIGEM ──────────────────────────────────
                  _labelSecao('Moeda de Origem'),
                  const SizedBox(height: 8),
                  _dropdownMoeda(
                    selecionada: _moedaOrigem,
                    onChanged: (moeda) {
                      if (moeda == null) return;
                      setState(() => _moedaOrigem = moeda);
                      _converter(_controller.text);
                    },
                  ),

                  const SizedBox(height: 16),

                  // ── Campo de entrada ─────────────────────────────────
                  _labelSecao('Valor a Converter'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _controller,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    decoration: InputDecoration(
                      hintText: '0,00',
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Text(
                          _moedaOrigem.simbolo,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1565C0),
                          ),
                        ),
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF0F4FF),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color(0xFF1565C0),
                          width: 2,
                        ),
                      ),
                    ),
                    onChanged: _converter,
                  ),

                  const SizedBox(height: 20),

                  // ── Botão de trocar ──────────────────────────────────
                  Center(
                    child: GestureDetector(
                      onTap: _trocarMoedas,
                      child: Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1565C0),
                          shape: BoxShape.circle,
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.blue,
                              blurRadius: 8,
                              offset: Offset(0, 3),
                            )
                          ],
                        ),
                        child: const Icon(
                          Icons.swap_vert,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Moeda de DESTINO ─────────────────────────────────
                  _labelSecao('Moeda de Destino'),
                  const SizedBox(height: 8),
                  _dropdownMoeda(
                    selecionada: _moedaDestino,
                    onChanged: (moeda) {
                      if (moeda == null) return;
                      setState(() => _moedaDestino = moeda);
                      _converter(_controller.text);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ── Card de resultado ────────────────────────────────────────
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.blue,
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  )
                ],
              ),
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 24),
              child: Column(
                children: [
                  const Text(
                    'Resultado',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${_moedaDestino.simbolo} ${_formatarResultado(_resultado)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _moedaDestino.nome,
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ── Taxas de referência ──────────────────────────────────────
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2))
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Taxas de Referência (em USD)',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Color(0xFF1565C0),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...moedas.map((m) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Text(m.bandeira, style: const TextStyle(fontSize: 18)),
                        const SizedBox(width: 8),
                        Text(m.codigo,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        const Spacer(),
                        Text(
                          m.codigo == 'USD'
                              ? '1.00'
                              : '${m.simbolo} ${m.taxaParaDolar.toStringAsFixed(m.codigo == 'BTC' ? 6 : 2)} = \$1',
                          style: const TextStyle(fontSize: 13, color: Colors.black54),
                        ),
                      ],
                    ),
                  )),
                ],
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // ── Helpers de UI ──────────────────────────────────────────────────────────

  Widget _labelSecao(String texto) {
    return Text(
      texto,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Colors.black54,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _dropdownMoeda({
    required MoedaModel selecionada,
    required ValueChanged<MoedaModel?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<MoedaModel>(
        value: selecionada,
        isExpanded: true,
        underline: const SizedBox(),
        icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF1565C0)),
        onChanged: onChanged,
        items: moedas.map((m) {
          return DropdownMenuItem<MoedaModel>(
            value: m,
            child: Row(
              children: [
                Text(m.bandeira, style: const TextStyle(fontSize: 22)),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(m.nome,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(m.codigo,
                        style: const TextStyle(color: Colors.black45, fontSize: 12)),
                  ],
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  String _formatarResultado(double valor) {
    if (_moedaDestino.codigo == 'BTC') {
      return valor.toStringAsFixed(8);
    }
    return valor.toStringAsFixed(2).replaceAll('.', ',');
  }
}