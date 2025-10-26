import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/alloy_provider.dart';
import 'alloy_edit_screen.dart';

class AlloyListScreen extends StatelessWidget {
  const AlloyListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<AlloyProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Material Alloy')),
      body: prov.loading
          ? const Center(child: CircularProgressIndicator())
          : prov.alloys.isEmpty
              ? const Center(child: Text('No alloys yet. Tap + to add.'))
              : ListView.builder(
                  itemCount: prov.alloys.length,
                  itemBuilder: (context, index) {
                    final a = prov.alloys[index];
                    return ListTile(
                      title: Text(a.name),
                      subtitle: Text('${a.composition} • MP=${a.meltingPoint}°C • σ=${a.conductivity}'),
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () async {
                            await Navigator.push(context, MaterialPageRoute(builder: (_) => AlloyEditScreen(alloy: a)));
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () async {
                            await prov.deleteAlloy(a.id!);
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Deleted')));
                          },
                        ),
                      ]),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => const AlloyEditScreen()));
        },
      ),
    );
  }
}
