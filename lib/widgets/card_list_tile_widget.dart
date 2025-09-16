import 'package:flutter/material.dart';

class CardListTileWidget extends StatelessWidget {
  final IconData leading;
  final String title;
  final String subtitle;
  final Widget trailing;
  final Function() onTap;

  const CardListTileWidget({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Builder(
        builder: (context) {
          return ListTile(
            leading: Icon(leading),
            title: Text(title),
            subtitle: Text(subtitle),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            trailing: trailing,
            onTap: onTap,
          );
        },
      ),
    );
  }
}
