import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/address_model.dart';
import '../providers/user_provider.dart';
import '../providers/auth_provider.dart';
import 'package:uuid/uuid.dart';

class AddAddressScreen extends StatefulWidget {
  final AddressModel? address;
  const AddAddressScreen({super.key, this.address});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _streetController = TextEditingController();
  final _cityController = TextEditingController();
  final _zipController = TextEditingController();
  final _phoneController = TextEditingController();
  String _addressType = 'HOME';
  bool _isDefault = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.address != null) {
      _nameController.text = widget.address!.name;
      _streetController.text = widget.address!.street;
      _cityController.text = widget.address!.city;
      _zipController.text = widget.address!.zip;
      _phoneController.text = widget.address!.phone;
      _addressType = widget.address!.type;
      _isDefault = widget.address!.isDefault;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    _zipController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userProvider = context.read<UserProvider>();
    final authProvider = context.read<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.address == null ? 'ADD NEW ADDRESS' : 'EDIT ADDRESS',
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ADDRESS TYPE',
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: ['HOME', 'OFFICE', 'OTHER'].map((type) {
                        final isSelected = _addressType == type;
                        return Padding(
                          padding: const EdgeInsets.only(right: 12.0),
                          child: ChoiceChip(
                            label: Text(type),
                            selected: isSelected,
                            onSelected: (selected) {
                              if (selected) setState(() => _addressType = type);
                            },
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 32),
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'FULL NAME'),
                      validator: (value) => value == null || value.isEmpty
                          ? 'Please enter name'
                          : null,
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _phoneController,
                      decoration: const InputDecoration(
                        labelText: 'PHONE NUMBER',
                      ),
                      keyboardType: TextInputType.phone,
                      validator: (value) => value == null || value.isEmpty
                          ? 'Please enter phone'
                          : null,
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _streetController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'STREET ADDRESS',
                      ),
                      validator: (value) => value == null || value.isEmpty
                          ? 'Please enter street'
                          : null,
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _cityController,
                            decoration: const InputDecoration(
                              labelText: 'CITY',
                            ),
                            validator: (value) => value == null || value.isEmpty
                                ? 'Please enter city'
                                : null,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextFormField(
                            controller: _zipController,
                            decoration: const InputDecoration(
                              labelText: 'ZIP CODE',
                            ),
                            validator: (value) => value == null || value.isEmpty
                                ? 'Please enter zip'
                                : null,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SwitchListTile(
                      title: const Text('Set as Default Address'),
                      value: _isDefault,
                      onChanged: (val) => setState(() => _isDefault = val),
                    ),
                    const SizedBox(height: 48),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            if (authProvider.uid == null) return;

                            setState(() => _isLoading = true);
                            try {
                              final address = AddressModel(
                                id: widget.address?.id ?? const Uuid().v4(),
                                name: _nameController.text.trim(),
                                street: _streetController.text.trim(),
                                city: _cityController.text.trim(),
                                zip: _zipController.text.trim(),
                                phone: _phoneController.text.trim(),
                                type: _addressType,
                                isDefault: _isDefault,
                              );

                              if (widget.address == null) {
                                await userProvider.addAddress(
                                  authProvider.uid!,
                                  address,
                                );
                              } else {
                                await userProvider.updateAddress(
                                  authProvider.uid!,
                                  address,
                                );
                              }

                              if (context.mounted) {
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      widget.address == null
                                          ? 'Address Saved Successfully'
                                          : 'Address Updated Successfully',
                                    ),
                                  ),
                                );
                              }
                            } catch (e) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Error: ${e.toString()}'),
                                  ),
                                );
                              }
                            } finally {
                              if (context.mounted)
                                setState(() => _isLoading = false);
                            }
                          }
                        },
                        child: Text(
                          widget.address == null
                              ? 'SAVE ADDRESS'
                              : 'UPDATE ADDRESS',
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
