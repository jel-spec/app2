// ═══════════════════════════════════════════════════
// lib/main.dart
// ═══════════════════════════════════════════════════
// ┌─ PASO 1 ────────────────────────────────────────┐
// │ Reemplaza los dos valores marcados con ← abajo  │
// │ con los datos reales de tu proyecto Supabase.   │
// └─────────────────────────────────────────────────┘
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:finanzas/caracteristicas/autenticacion/autenprovider.dart';
import 'package:finanzas/caracteristicas/autenticacion/autenscreen.dart';
import 'package:finanzas/caracteristicas/categorias/categoriaprovider.dart';
import 'package:finanzas/caracteristicas/dashboard/dashboardprovider.dart';
import 'package:finanzas/caracteristicas/presupuesto/metapresprovider.dart';
import 'package:finanzas/caracteristicas/transaccion/providertrans.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ▼▼▼ PEGA AQUÍ TUS CREDENCIALES DE SUPABASE ▼▼▼
  await Supabase.initialize(
    url:     'https://ovkseukgiopezbndpflq.supabase.co/rest/v1/',      // ← Project URL
    anonKey: 'sb_publishable_iL5XirkvcEOuiPac2F4eZw_zktx7WxZ', // ← anon / public key
  );
  // ▲▲▲ ─────────────────────────────────────── ▲▲▲

  runApp(const AppPrincipal());
}

class AppPrincipal extends StatelessWidget {
  const AppPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Autenprovider()),
        ChangeNotifierProvider(create: (_) => ProviderTrans()),
        ChangeNotifierProvider(create: (_) => ProviderMetaPres()),
        ChangeNotifierProvider(create: (_) => CategoriaProvider()),
        ChangeNotifierProvider(create: (_) => DashboardProvider()),
      ],
      child: MaterialApp(
        title: 'Finanzas',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
          useMaterial3: true,
        ),
        home: const AutenScreen(),
      ),
    );
  }
}