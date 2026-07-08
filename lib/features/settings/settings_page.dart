import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Configurações"),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.dark_mode),
            title: Text("Tema Escuro"),
            subtitle: Text("Em breve"),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.backup),
            title: Text("Backup"),
            subtitle: Text("Em breve"),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.restore),
            title: Text("Restaurar Backup"),
            subtitle: Text("Em breve"),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.file_upload),
            title: Text("Exportar Banco"),
            subtitle: Text("Em breve"),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text("StickerBrain"),
            subtitle: Text("Versão 1.0"),
          ),
        ],
      ),
    );
  }
}