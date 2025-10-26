import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/alloy.dart';
import '../providers/alloy_provider.dart';

class AlloyEditScreen extends StatefulWidget {
  final Alloy? alloy;
  const AlloyEditScreen({super.key, this.alloy});

  @override
  State<AlloyEditScreen> createState() => _AlloyEditScreenState();
}

class _AlloyEditScreenState extends State<AlloyEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late String name, composition;
  late double meltingPoint, conductivity, hardness;

  @override
  void initState() {
    super.initState();
    final a = widget.alloy;
    name = a?.name ?? '';
    composition = a?.composition ?? '';
    meltingPoint = a?.meltingPoint ?? 0.0;
    conductivity = a?.conductivity ?? 0.0;
    hardness = a?.hardness ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<AlloyProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text(widget.alloy == null ? 'Add Alloy' : 'Edit Alloy')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                initialValue: name,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (v) => (v==null || v.isEmpty) ? 'Required' : null,
                onSaved: (v) => name = v!.trim(),
              ),
              TextFormField(
                initialValue: composition,
                decoration: const InputDecoration(labelText: 'Composition (e.g. Cu:70,Zn:30)'),
                onSaved: (v) => composition = v ?? '',
              ),
              TextFormField(
                initialValue: meltingPoint.toString(),
                decoration: const InputDecoration(labelText: 'Melting Point (°C)'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (v) => (v==null || double.tryParse(v)==null) ? 'Invalid' : null,
                onSaved: (v) => meltingPoint = double.parse(v!),
              ),
              TextFormField(
                initialValue: conductivity.toString(),
                decoration: const InputDecoration(labelText: 'Conductivity'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (v) => (v==null || double.tryParse(v)==null) ? 'Invalid' : null,
                onSaved: (v) => conductivity = double.parse(v!),
              ),
              TextFormField(
                initialValue: hardness.toString(),
                decoration: const InputDecoration(labelText: 'Hardness'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (v) => (v==null || double.tryParse(v)==null) ? 'Invalid' : null,
                onSaved: (v) => hardness = double.parse(v!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                child: const Text('Save'),
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  _formKey.currentState!.save();
                  final a = Alloy(
                    id: widget.alloy?.id,
                    name: name,
                    composition: composition,
                    meltingPoint: meltingPoint,
                    conductivity: conductivity,
                    hardness: hardness,
                  );
                  if (widget.alloy == null) {
                    await prov.addAlloy(a);
                  } else {
                    await prov.updateAlloy(a);
                  }
                  Navigator.pop(context);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
