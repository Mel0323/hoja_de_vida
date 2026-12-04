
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

  // Colores originales
  static const Color turquesa = Color(0xFF19C9C9);
  static const Color fondo = Color(0xFFFFF5FC);
  static const Color texto = Color(0xFF405568);

  // Método para abrir una nueva pantalla
  void abrirSeccion(
    BuildContext context,
    String titulo,
    IconData icono,
    List<String> contenido,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PantallaSeccion(
          titulo: titulo,
          icono: icono,
          contenido: contenido,
        ),
      ),
    );
  }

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
                botonSeccion(
                  context,
                  'Información Personal',
                  Icons.person,
                  const [
                    'Nombre: Melany Tatiana Mena Muñoz',
                    'Ciudad: Cali, Colombia',
                    'Teléfono: 3042814315',
                    'Correo: melanytatianamena23@gmail.com',
                  ],
                ),

                // Formación académica
                botonSeccion(
                  context,
                  'Formación Académica',
                  Icons.school,
                  const [
                    'Programa: Ingeniería de Sistemas',
                    'Institución: Universidad Antonio José Camacho',
                    'Nivel académico: Séptimo semestre',
                  ],
                ),

                // Experiencia laboral
                botonSeccion(
                  context,
                  'Experiencia Laboral',
                  Icons.work,
                  const [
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
                botonSeccion(
                  context,
                  'Habilidades',
                  Icons.star,
                  const [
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

  // Botón que dirige a otra pantalla
  Widget botonSeccion(
    BuildContext context,
    String titulo,
    IconData icono,
    List<String> contenido,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),

      child: Material(
        color: turquesa,
        borderRadius: BorderRadius.circular(15),
        clipBehavior: Clip.antiAlias,

        child: InkWell(
          onTap: () {
            abrirSeccion(context, titulo, icono, contenido);
          },

          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 17,
            ),

            child: Row(
              children: [
                Icon(
                  icono,
                  color: texto,
                  size: 25,
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: Text(
                    titulo,
                    style: const TextStyle(
                      color: texto,
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const Icon(
                  Icons.chevron_right,
                  color: texto,
                  size: 30,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Pantalla individual para cada sección
class PantallaSeccion extends StatelessWidget {
  final String titulo;
  final IconData icono;
  final List<String> contenido;

  const PantallaSeccion({
    super.key,
    required this.titulo,
    required this.icono,
    required this.contenido,
  });

  static const Color turquesa = Color(0xFF19C9C9);
  static const Color fondo = Color(0xFFFFF5FC);
  static const Color texto = Color(0xFF405568);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,

      // Barra superior con botón para regresar
      appBar: AppBar(
        backgroundColor: turquesa,
        elevation: 0,
        title: Text(
          titulo,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 21,
          ),
        ),
      ),

      // Información de la sección seleccionada
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 650),
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const SizedBox(height: 20),

              // Icono de la sección
              CircleAvatar(
                radius: 45,
                backgroundColor: turquesa,
                child: Icon(
                  icono,
                  color: texto,
                  size: 45,
                ),
              ),

              const SizedBox(height: 25),

              // Título
              Text(
                titulo,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 25),

              // Información
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: contenido.map((dato) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                          ),

                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.circle,
                                size: 8,
                                color: texto,
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Text(
                                  dato,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.black87,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Botón para volver
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  icon: const Icon(Icons.arrow_back),

                  label: const Text('Volver al inicio'),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: turquesa,
                    foregroundColor: texto,
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                    ),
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
    );
  }
}
