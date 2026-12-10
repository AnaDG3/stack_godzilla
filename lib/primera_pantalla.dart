import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// Nos creamos un enumerado para definir los radiobuttons
enum TheColors { red, blue }

class PrimeraPantalla extends StatefulWidget {
  const PrimeraPantalla({super.key});

  @override
  State<PrimeraPantalla> createState() => _PrimeraPantallaForm();
}

class _PrimeraPantallaForm extends State<PrimeraPantalla> {
  final _formKey = GlobalKey<FormState>();

  // 1. Nos creamos el controlador del campo de entrada.
  TextEditingController textCtrl = TextEditingController();

  // Crear una variable para usarla en groupValue
  TheColors _choice = TheColors.red;

  // CHECKBOX
  bool? _is_active = false;

  // Slider
  double _currentSliderValue = 0.0;

  // Range Slider
  RangeValues _currentRangeValues = RangeValues(20, 80);

  @override
  void initState() {
    super.initState();
    textCtrl.addListener(_printLatestValue); // 3. Añadimos escuchas
  }

  @override
  void dispose() {
    textCtrl.removeListener(_printLatestValue);
    textCtrl.dispose(); // 4. Eliminar el controlador
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                // 1. Imagen de fondo (Godzilla)
                Image.asset(
                  "assets/images/Godzilla.png",
                  fit: BoxFit.cover,
                ),

                // 2. Capa superior con textos, logos y botón
                Positioned.fill(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: screenWidth * 0.06,
                      top: screenWidth * 0.14,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Título principal
                        Text(
                          "GODZILLA II",
                          style: TextStyle(
                            color: Colors.lightBlueAccent,
                            fontSize: screenWidth * 0.045,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 6),

                        // Subtítulo
                        Text(
                          "THE KING OF MONSTERS",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: screenWidth * 0.032,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Sinopsis
                        SizedBox(
                          width: screenWidth * 0.42,
                          child: Text(
                            "The Legendary Titan Godzilla Returns To Face His Greatest "
                                "Challenge Yet - Three Ancient Super-Species Known As The Titans, "
                                "Awakened and Vying For Dominance . Only Godzilla can stand "
                                "Against Them, But To Restore Order And Save Humanity.He May "
                                "Need The Help Of Other Legendary Creatures,Like Mythical "
                                "Mothra And The Fiery Rodan. Prepare For A Spectacular Clash Of "
                                "Titans As The Fate Of The World Hangs In The Balance.",
                            style: TextStyle(
                              color: Colors.lightBlueAccent,
                              fontSize: screenWidth * 0.0115,
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 3. Logos inferiores izquierdos (HBO max, IMAX 3D, LEGENDARY)
                Positioned(
                  left: screenWidth * 0.06,
                  bottom: screenWidth * 0.025,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/HBO.png",
                        height: screenWidth * 0.05,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(width: screenWidth * 0.05),
                      Image.asset(
                        "assets/images/IMAX.png",
                        height: screenWidth * 0.05,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(width: screenWidth * 0.05),
                      Image.asset(
                        "assets/images/legendary.png",
                        height: screenWidth * 0.09,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ),

                // 4. Botón "BUY TICKETS" abajo a la derecha
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: SizedBox(
                    width: screenWidth * 0.26,
                    height: screenWidth * 0.11,
                    child: ElevatedButton(
                      onPressed: () {
                        // Acción al pulsar BUY TICKETS
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CupertinoColors.activeBlue,
                        foregroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        "BUY TICKETS",
                        style: TextStyle(
                          fontSize: screenWidth * 0.018,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Aquí debajo puedes seguir añadiendo el resto de tu formulario
            // (_formKey, textCtrl, _choice, _is_active, sliders, etc.)
          ],
        ),
      ),
    );
  }

  void _printLatestValue() {
    debugPrint(
      "Estamos haciendo uso de TEXTEDITINGCONTROLLER: ${textCtrl.text}",
    );
  }
}