import 'package:flutter/material.dart';
import '../transaccion/apiservice.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // CORRECCIÓN 1: controller → controladorTexto
  final TextEditingController controladorTexto = TextEditingController();
  List<String> mensajes = [];
  // CORRECCIÓN 2: isLoading → estaCargando (en la pantalla, no en un provider)
  bool estaCargando = false;

  // enviar ya estaba en español ✓
  void enviar() async {
    if (controladorTexto.text.trim().isEmpty) return;
    // CORRECCIÓN 3: controller → controladorTexto
    String pregunta = controladorTexto.text;
    setState(() {
      mensajes.add('Tú: $pregunta');
      estaCargando = true;
    });
    controladorTexto.clear();

    String respuesta = await ApiService.enviarPregunta(pregunta);
    setState(() {
      mensajes.add('IA: $respuesta');
      estaCargando = false;
    });
  }

  @override
  void dispose() {
    controladorTexto.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Asesor Financiero IA')),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: mensajes.length,
                itemBuilder: (context, indice) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    child: Text(mensajes[indice]),
                  );
                },
              ),
            ),
            // CORRECCIÓN 4: isLoading → estaCargando
            if (estaCargando) const LinearProgressIndicator(),
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                border:
                const Border(top: BorderSide(color: Colors.grey)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      // CORRECCIÓN 5: controller → controladorTexto
                      controller: controladorTexto,
                      decoration: InputDecoration(
                        hintText: 'Ej. ¿Dónde invertir \$500?',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 15),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    // CORRECCIÓN 6: isLoading → estaCargando
                    onPressed: estaCargando ? null : enviar,
                    icon: const Icon(Icons.send, color: Colors.blue),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}