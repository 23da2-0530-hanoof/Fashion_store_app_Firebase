import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/routes.dart';
import '../providers/user_provider.dart';
import '../providers/auth_provider.dart';
import '../models/payment_method_model.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userProvider = context.watch<UserProvider>();
    final authProvider = context.watch<AuthProvider>();

    final bool isSelectionMode =
        ModalRoute.of(context)?.settings.arguments as bool? ?? false;

    if (userProvider.currentUser == null &&
        !userProvider.isLoading &&
        authProvider.uid != null) {
      Future.microtask(() => userProvider.fetchUser(authProvider.uid!));
    }

    final PaymentMethodModel demoPayment = PaymentMethodModel(
      id: 'demo_card',
      cardHolderName: 'Demo User',
      cardNumberLast4: '4242',
      expiryDate: '12/28',
      cardType: 'VISA',
      isDefault: false,
    );

    final List<PaymentMethodModel> paymentMethods = [
      demoPayment,
      ...(userProvider.currentUser?.paymentMethods ?? []),
    ];

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'PAYMENT METHODS',
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurface,
            letterSpacing: 2,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: userProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: paymentMethods.length,
              itemBuilder: (context, index) {
                final method = paymentMethods[index];
                return _buildPaymentCard(context, method, isSelectionMode);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.addPayment),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildPaymentCard(
    BuildContext context,
    PaymentMethodModel method,
    bool isSelectionMode,
  ) {
    final theme = Theme.of(context);
    final isDefault = method.isDefault;
    final authProvider = context.read<AuthProvider>();

    return GestureDetector(
      onTap: isSelectionMode ? () => Navigator.pop(context, method) : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDefault
              ? theme.colorScheme.primary
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: theme.colorScheme.primary.withValues(alpha: 0.1),
          ),
          boxShadow: isDefault
              ? [
                  BoxShadow(
                    color: theme.colorScheme.primary.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Icon(
              method.cardType == 'VISA'
                  ? Icons.credit_card
                  : Icons.credit_card_outlined,
              color: isDefault ? Colors.white : theme.colorScheme.primary,
              size: 32,
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '**** **** **** ${method.cardNumberLast4}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: isDefault
                          ? Colors.white
                          : theme.colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Expires ${method.expiryDate}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isDefault
                          ? Colors.white70
                          : theme.colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
            if (!isSelectionMode && method.id != 'demo_card')
              IconButton(
                icon: Icon(
                  Icons.delete_outline,
                  color: isDefault ? Colors.white70 : Colors.redAccent,
                ),
                onPressed: () {
                  context.read<UserProvider>().removePaymentMethod(
                    authProvider.uid!,
                    method.id,
                  );
                },
              ),
            if (isDefault && isSelectionMode)
              const Icon(Icons.check_circle, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }
}
