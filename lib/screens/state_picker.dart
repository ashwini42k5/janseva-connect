import 'package:flutter/material.dart';
import '../data/saved_store.dart';
import '../data/states.dart';
import '../l10n/app_localizations.dart';

Future<void> showStatePicker(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (ctx) {
      final current = userState.value;
      final noState = current == null || current == 'All';
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        builder: (ctx, controller) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                ctx.tr('select_state'),
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: ListView(
                controller: controller,
                children: [
                  ListTile(
                    leading: const Icon(Icons.public),
                    title: Text(ctx.tr('all_india')),
                    selected: noState,
                    trailing: noState ? const Icon(Icons.check) : null,
                    onTap: () {
                      setUserState('All');
                      Navigator.pop(ctx);
                    },
                  ),
                  ...indianStates.map((s) => ListTile(
                        title: Text(s),
                        selected: current == s,
                        trailing:
                            current == s ? const Icon(Icons.check) : null,
                        onTap: () {
                          setUserState(s);
                          Navigator.pop(ctx);
                        },
                      )),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}