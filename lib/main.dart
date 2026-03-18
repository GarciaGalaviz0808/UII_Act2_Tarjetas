import 'package:flutter/material.dart';

void main() => runApp(const ArtStoreApp());

class ArtStoreApp extends StatelessWidget {
  const ArtStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Art Store',
      home: const ProductListScreen(),
    );
  }
}

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  final List<Map<String, String>> products = const [
    {
      'name': 'Kit profesional de óleo',
      'desc': 'Kit de óleo con caballete, ste de óleo y pinciles para profesionales .',
      'price': '\$785.00',
      'img': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/%C3%B3leo2.png'
    },
    {
      'name': 'Set de Pinceles',
      'desc': 'Variedad de puntas para diferentes técnicas de pintura.',
      'price': '\$420.00',
      'img': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/pinceles.jpg'
    },
    {
      'name': 'Paleta de Mezclas',
      'desc': 'Superficie lisa y fácil de limpiar para tus combinaciones.',
      'price': '\$150.00',
      'img': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/paleta.PNG'
    },
    {
      'name': 'Set Óleo Premium',
      'desc': 'Colección seleccionada de colores esenciales para artistas.',
      'price': '\$950.00',
      'img': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/oleo4.PNG'
    },
    {
      'name': 'Caballete de Madera',
      'desc': 'Estructura robusta y ajustable para lienzos de todo tamaño.',
      'price': '\$1,350.00',
      'img': 'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/caballete.PNG'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF5E6),
      body: Column(
        children: [
          // HEADER
          Stack(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage('https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/header.PNG'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 60,
                left: 20,
                child: Row(
                  children: [
                    Image.network(
                      'https://raw.githubusercontent.com/GarciaGalaviz0808/imgs/refs/heads/main/logo%20(1).png',
                      height: 60,
                    ),
                    const SizedBox(width: 15),
                    const Text(
                      'Art Store',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 10.0,
                            color: Color(0xFF3E2723),
                            offset: Offset(3, 3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          // LISTA
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return ProductCard(product: products[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatefulWidget {
  final Map<String, String> product;
  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false), 
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: isHovered ? const Color(0xFFD7CCC8) : const Color(0xFFEFEBE9),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFF3E2723),
            width: 1.5,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFF3E2723),
              offset: Offset(4, 4),
              blurRadius: 5,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // IMAGEN A LA IZQUIERDA
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  widget.product['img']!,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 20),
              
              // INFORMACIÓN A LA DERECHA
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.product['name']!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3E2723),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.product['desc']!,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.brown[900],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.product['price']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF5D4037),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}