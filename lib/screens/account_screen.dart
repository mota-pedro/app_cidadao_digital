import 'package:flutter/material.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  // Dados do usuário (em produção, viriam de uma API ou banco de dados)
  final String userName = "João Silva";
  final String userEmail = "joao.silva@email.com";
  final String userCpf = "123.***.***-01";

  // Lista de serviços favoritados (em produção, viriam de um banco de dados)
  final List<Map<String, String>> favoriteServices = [
    {
      "name": "INSS (Meu INSS)",
      "description": "Consulta de benefícios, extratos, perícias e agendamentos.",
      "category": "Previdência",
      "url": "https://meu.inss.gov.br",
    },
    {
      "name": "Meu SUS Digital",
      "description": "Carteira de vacinação, exames, consultas e serviços de saúde.",
      "category": "Saúde",
      "url": "https://meususdigital.saude.gov.br",
    },
    {
      "name": "e-Título",
      "description": "Título de eleitor digital, justificativa e locais de votação.",
      "category": "Eleições",
      "url": "https://www.tse.jus.br/eleitor/servicos/etitulo",
    },
  ];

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

  void _removeFavorite(int index) {
    setState(() {
      favoriteServices.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Serviço removido dos favoritos'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: theme.surface,
      body: CustomScrollView(
        slivers: [
          // AppBar com perfil do usuário
          SliverAppBar(
            automaticallyImplyLeading: false,
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: theme.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      theme.primary,
                      theme.primary.withOpacity(0.8),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      // Avatar do usuário
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.person,
                          size: 40,
                          color: theme.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Nome do usuário
                      Text(
                        userName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Email
                      Text(
                        userEmail,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Informações do usuário
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Informações Pessoais',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildInfoRow(Icons.badge, 'CPF', userCpf),
                      const Divider(height: 24),
                      _buildInfoRow(Icons.email, 'Email', userEmail),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Navegar para editar perfil
                          },
                          icon: const Icon(Icons.edit),
                          label: const Text('Editar Perfil'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Título "Meus Serviços"
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Row(
                children: [
                  Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Meus Serviços',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Lista de serviços favoritados
          favoriteServices.isEmpty
              ? SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  Icon(
                    Icons.star_border,
                    size: 64,
                    color: theme.onSurfaceVariant.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Nenhum serviço favoritado',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: theme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Adicione serviços aos favoritos para acesso rápido',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: theme.onSurfaceVariant.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
          )
              : SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  return _buildFavoriteCard(
                    favoriteServices[index],
                    index,
                  );
                },
                childCount: favoriteServices.length,
              ),
            ),
          ),

          // Espaçamento final
          const SliverToBoxAdapter(
            child: SizedBox(height: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFavoriteCard(Map<String, String> service, int index) {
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
        onTap: () {
          // Abrir o serviço
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ícone da categoria
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: categoryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getCategoryIcon(category),
                  color: categoryColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              // Conteúdo
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service['name']!,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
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
                          fontSize: 11,
                          color: categoryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Botão de remover favorito
              IconButton(
                icon: const Icon(Icons.star, color: Colors.amber),
                onPressed: () => _removeFavorite(index),
                tooltip: 'Remover dos favoritos',
              ),
            ],
          ),
        ),
      ),
    );
  }
}