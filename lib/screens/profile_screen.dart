import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/routes.dart';
import '../providers/auth_provider.dart';
import '../providers/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showEditNameDialog(
    BuildContext context,
    String currentName,
    String uid,
  ) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Name'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Full Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (controller.text.trim().isNotEmpty) {
                try {
                  await context.read<UserProvider>().updateProfile(
                    uid,
                    fullName: controller.text.trim(),
                  );
                  if (context.mounted) Navigator.pop(context);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error updating name: $e')),
                    );
                  }
                }
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage(BuildContext context, String uid) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Feature Unavailable'),
        content: const Text(
          'Profile picture updates are currently not available.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    final authProvider = context.watch<AuthProvider>();
    final userProvider = context.watch<UserProvider>();
    final user = userProvider.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: userProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Center(
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundColor: theme.colorScheme.primary,
                              child: ClipOval(
                                child:
                                    (user?.profilePicUrl != null &&
                                        user!.profilePicUrl!.isNotEmpty)
                                    ? CachedNetworkImage(
                                        imageUrl: user.profilePicUrl!,
                                        width: 100,
                                        height: 100,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                            const CircularProgressIndicator(
                                              color: Colors.white,
                                            ),
                                        errorWidget: (context, url, error) =>
                                            _buildInitialsPlaceholder(
                                              user,
                                              authProvider,
                                              theme,
                                            ),
                                      )
                                    : _buildInitialsPlaceholder(
                                        user,
                                        authProvider,
                                        theme,
                                      ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: InkWell(
                                onTap: () {
                                  if (authProvider.uid != null) {
                                    _pickImage(context, authProvider.uid!);
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          user?.fullName ?? authProvider.name,
                          style: theme.textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          authProvider.email,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.6,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        OutlinedButton(
                          onPressed: () {
                            if (authProvider.uid != null) {
                              _showEditNameDialog(
                                context,
                                user?.fullName ?? authProvider.name,
                                authProvider.uid!,
                              );
                            }
                          },
                          child: const Text('EDIT PROFILE'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 48),

                  _buildMenuItem(
                    context,
                    Icons.shopping_bag_outlined,
                    'My Orders',
                    () {
                      Navigator.pushNamed(context, AppRoutes.orders);
                    },
                  ),
                  _buildMenuItem(
                    context,
                    Icons.favorite_border,
                    'Wishlist',
                    () {
                      Navigator.pushNamed(context, AppRoutes.wishlist);
                    },
                  ),
                  _buildMenuItem(
                    context,
                    Icons.location_on_outlined,
                    'Shipping Addresses',
                    () {
                      Navigator.pushNamed(context, AppRoutes.addresses);
                    },
                  ),
                  _buildMenuItem(
                    context,
                    Icons.payment_outlined,
                    'Payment Methods',
                    () {
                      Navigator.pushNamed(context, AppRoutes.payment);
                    },
                  ),
                  _buildMenuItem(
                    context,
                    Icons.settings_outlined,
                    'Settings',
                    () {
                      Navigator.pushNamed(context, AppRoutes.settings);
                    },
                  ),
                  const Divider(height: 32),

                  _buildMenuItem(context, Icons.logout, 'Log Out', () {
                    context.read<AuthProvider>().logout();
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.login,
                      (route) => false,
                    );
                  }, color: theme.colorScheme.error),
                ],
              ),
            ),
    );
  }

  Widget _buildInitialsPlaceholder(
    dynamic user,
    dynamic authProvider,
    ThemeData theme,
  ) {
    return Center(
      child: Text(
        (user?.fullName != null && user!.fullName.isNotEmpty)
            ? user.fullName[0].toUpperCase()
            : (authProvider.email.isNotEmpty)
            ? authProvider.email[0].toUpperCase()
            : 'U',
        style: theme.textTheme.headlineLarge?.copyWith(color: Colors.white),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap, {
    Color? color,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: color ?? Theme.of(context).colorScheme.onSurface,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? Theme.of(context).colorScheme.onSurface,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }
}
