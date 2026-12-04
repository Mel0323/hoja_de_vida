
import 'package:flutter/material.dart';

void main() {
  runApp(const MiHojaDeVida());
}

// Aplicación principal
class MiHojaDeVida extends StatelessWidget {
  const MiHojaDeVida({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Hoja de Vida',
      theme: ThemeData(
        useMaterial3: false,
        fontFamily: 'Arial',
      ),
      home: const PantallaPrincipal(),
    );
  }
}

// Pantalla principal
class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  // Colores de la aplicación
  static const Color turquesa = Color(0xFF19C9C9);
  static const Color fondo = Color(0xFFFFF5FC);
  static const Color texto = Color(0xFF405568);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,

      // Barra superior
      appBar: AppBar(
        backgroundColor: turquesa,
        elevation: 0,
        title: const Text(
          'Mi Hoja de Vida',
          style: TextStyle(
            color: Colors.white,
            fontSize: 23,
          ),
        ),
      ),

      // Contenido principal
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 650),
            padding: const EdgeInsets.fromLTRB(8, 15, 8, 25),
            child: Column(
              children: [

                // Fotografía
                CircleAvatar(
                  radius: 78,
                  backgroundColor: turquesa,
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/foto.jpg',
                      width: 156,
                      height: 156,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.person,
                          size: 90,
                          color: Colors.white,
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // Nombre completo
                const Text(
                  'Melany Tatiana Mena Muñoz',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Estudiante de Ingeniería de Sistemas',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 25),

                // Información personal
                seccion(
                  titulo: 'Información Personal',
                  icono: Icons.person,
                  contenido: const [
                    'Nombre: Melany Tatiana Mena Muñoz',
                    'Ciudad: Cali, Colombia',
                    'Teléfono: 3042814315',
                    'Correo: melanytatianamena23@gmail.com',
                  ],
                ),

                // Formación académica
                seccion(
                  titulo: 'Formación Académica',
                  icono: Icons.school,
                  contenido: const [
                    'Programa: Ingeniería de Sistemas',
                    'Institución: Universidad Antonio José Camacho',
                    'Nivel académico: Séptimo semestre',
                  ],
                ),

                // Experiencia laboral
                seccion(
                  titulo: 'Experiencia Laboral',
                  icono: Icons.work,
                  contenido: const [
                    'Practicante de Ingeniería de Sistemas',
                    'Asesorías Ambientales Marítimas Industriales',
                    'Monitora Académica',
                    'Fundación Tecnológica Autónoma del Pacífico',
                    'Monitora de Inteligencia Artificial',
                    'Proyecto Talento Tech Valle',
                    'Auxiliar de ventas',
                    'Copy-Camacho',
                  ],
                ),

                // Habilidades
                seccion(
                  titulo: 'Habilidades',
                  icono: Icons.star,
                  contenido: const [
                    'Liderazgo',
                    'Proactividad',
                    'Creatividad',
                    'Adaptación',
                    'Toma de decisiones',
                    'Resolución de conflictos',
                    'Trabajo en equipo',
                    'Comunicación',
                  ],
                ),

                const SizedBox(height: 20),

                // Pie de página
                const Text(
                  'Melany Tatiana Mena Muñoz',
                  style: TextStyle(
                    color: turquesa,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Método para crear las secciones desplegables
  
// Método para crear las secciones desplegables
Widget seccion({
  required String titulo,
  required IconData icono,
  required List<String> contenido,
}) {
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.only(bottom: 10),

    child: Material(
      color: turquesa,
      borderRadius: BorderRadius.circular(15),
      clipBehavior: Clip.antiAlias,

      child: Theme(
        data: ThemeData(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),

        child: ExpansionTile(
          leading: Icon(
            icono,
            color: texto,
            size: 25,
          ),

          title: Text(
            titulo,
            style: const TextStyle(
              color: texto,
              fontSize: 17,
              fontWeight: FontWeight.w500,
            ),
          ),

          trailing: const Icon(
            Icons.chevron_right,
            color: texto,
            size: 30,
          ),

          childrenPadding: const EdgeInsets.fromLTRB(
            18, 0, 18, 15,
          ),

          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(10),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: contenido.map((dato) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Icon(
                          Icons.circle,
                          size: 7,
                          color: texto,
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            dato,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
}