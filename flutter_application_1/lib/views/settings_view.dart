import 'package:flutter/material.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Configuración"),
      ),
      body: ListView(
        children: [
          _SettingsSection(
            title: "General",
            children: [
              _SettingsItem(
                icon: Icons.dark_mode_outlined,
                title: "Modo Oscuro",
                trailing: Switch(value: false, onChanged: (v) {}),
              ),
              _SettingsItem(
                icon: Icons.language_rounded,
                title: "Idioma",
                subtitle: "Español",
                onTap: () {},
              ),
            ],
          ),
          _SettingsSection(
            title: "Privacidad",
            children: [
              _SettingsItem(
                icon: Icons.security_rounded,
                title: "Cambiar Contraseña",
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.visibility_off_rounded,
                title: "Perfil Público",
                trailing: Switch(value: true, onChanged: (v) {}),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        ...children,
      ],
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsItem({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: trailing ?? (onTap != null ? const Icon(Icons.chevron_right_rounded) : null),
      onTap: onTap,
    );
  }
}
