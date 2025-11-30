import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final services = [
    {
      "name": "INSS (Meu INSS)",
      "description": "Consulta de benefícios, extratos, perícias e agendamentos.",
      "category": "Previdência",
      "url": "https://meu.inss.gov.br",
    },
    {
      "name": "CadÚnico",
      "description": "Consulta ao cadastro, benefícios e atualização cadastral.",
      "category": "Assistência Social",
      "url": "https://meucadunico.cidadania.gov.br",
    },
    {
      "name": "e-Título",
      "description": "Título de eleitor digital, justificativa e locais de votação.",
      "category": "Eleições",
      "url": "https://www.tse.jus.br/eleitor/servicos/etitulo",
    },
    {
      "name": "Detran",
      "description": "CNH, veículos, multas e serviços de trânsito.",
      "category": "Transporte",
      "url": "https://www.gov.br/pt-br/temas/transito",
    },
    {
      "name": "SINE / Emprega Brasil",
      "description": "Vagas de emprego, seguro-desemprego e cursos.",
      "category": "Trabalho",
      "url": "https://empregabrasil.mte.gov.br",
    },
    {
      "name": "Consulta CPF",
      "description": "Situação cadastral do CPF na Receita Federal.",
      "category": "Documentos",
      "url": "https://servicos.receita.fazenda.gov.br/servicos/cpf/consultasituacao",
    },
    {
      "name": "Portal Gov.br",
      "description": "Portal de acesso a serviços do governo federal.",
      "category": "Governo Digital",
      "url": "https://www.gov.br",
    },
    {
      "name": "Meu SUS Digital",
      "description": "Carteira de vacinação, exames, consultas e serviços de saúde.",
      "category": "Saúde",
      "url": "https://meususdigital.saude.gov.br",
    },
    {
      "name": "FGTS Digital",
      "description": "Consulta de saldo e movimentação do FGTS.",
      "category": "Trabalho",
      "url": "https://www.fgts.gov.br",
    },
    {
      "name": "Receita Federal",
      "description": "Consulta ao IRPF, restituição e declarações.",
      "category": "Tributos",
      "url": "https://www.gov.br/receitafederal",
    },
    {
      "name": "Bolsa Família",
      "description": "Consulta de benefícios, pagamento e cadastro.",
      "category": "Assistência Social",
      "url": "https://www.gov.br/mds/pt-br/acesso-a-informacao/beneficios/bolsa-familia",
    },
    {
      "name": "Procon",
      "description": "Registro de reclamações e acompanhamento de processos.",
      "category": "Direitos do Consumidor",
      "url": "https://consumidor.gov.br",
    },
  ];

  String? selectedCategory;

  List<String> get categories {
    final cats = services.map((s) => s['category'] as String).toSet().toList();
    cats.sort();
    return cats;
  }

  List<Map<String, String>> get filteredServices {
    if (selectedCategory == null) {
      return services.cast<Map<String, String>>();
    }
    return services
        .where((s) => s['category'] == selectedCategory)
        .cast<Map<String, String>>()
        .toList();
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Previdência':
        return Icons.account_balance_wallet;
      case 'Assistência Social':
        return Icons.people;
      case 'Eleições':
        return Icons.how_to_vote;
      case 'Transporte':
        return Icons.directions_car;
      case 'Trabalho':
        return Icons.work;
      case 'Documentos':
        return Icons.description;
      case 'Governo Digital':
        return Icons.language;
      case 'Saúde':
        return Icons.local_hospital;
      case 'Tributos':
        return Icons.receipt_long;
      case 'Direitos do Consumidor':
        return Icons.shield;
      default:
        return Icons.category;
    }
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Previdência':
        return Colors.blue;
      case 'Assistência Social':
        return Colors.green;
      case 'Eleições':
        return Colors.purple;
      case 'Transporte':
        return Colors.orange;
      case 'Trabalho':
        return Colors.teal;
      case 'Documentos':
        return Colors.indigo;
      case 'Governo Digital':
        return Colors.cyan;
      case 'Saúde':
        return Colors.red;
      case 'Tributos':
        return Colors.amber;
      case 'Direitos do Consumidor':
        return Colors.deepPurple;
      default:
        return Colors.grey;
    }
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Não foi possível abrir o link')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: theme.surface,
      body: Column(
        children: [
          // Filtro de categorias
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChip(
                    label: const Text('Todos'),
                    selected: selectedCategory == null,
                    onSelected: (selected) {
                      setState(() {
                        selectedCategory = null;
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                  ...categories.map((category) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(category),
                      selected: selectedCategory == category,
                      onSelected: (selected) {
                        setState(() {
                          selectedCategory = selected ? category : null;
                        });
                      },
                    ),
                  )),
                ],
              ),
            ),
          ),
          // Lista de serviços
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredServices.length,
              itemBuilder: (context, index) {
                return _buildCard(filteredServices[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(Map<String, String> service) {
    final category = service['category']!;
    final categoryColor = _getCategoryColor(category);
    final theme = Theme.of(context).colorScheme;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () => _openUrl(service['url']!),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ícone da categoria
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: categoryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getCategoryIcon(category),
                  color: categoryColor,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              // Conteúdo
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nome do serviço
                    Text(
                      service['name']!,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Categoria
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: categoryColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 12,
                          color: categoryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Descrição
                    Text(
                      service['description']!,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: theme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              // Ícone de navegação
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: theme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}