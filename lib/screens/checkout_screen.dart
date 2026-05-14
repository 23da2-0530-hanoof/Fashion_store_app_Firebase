import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import '../providers/auth_provider.dart';
import '../providers/user_provider.dart';
import '../models/order_model.dart';
import '../models/address_model.dart';
import '../models/payment_method_model.dart';
import '../core/routes.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final PaymentMethodModel _demoPayment = PaymentMethodModel(
    id: 'demo_card',
    cardHolderName: 'Demo User',
    cardNumberLast4: '4242',
    expiryDate: '12/28',
    cardType: 'VISA',
    isDefault: true,
  );

  PaymentMethodModel? _selectedPaymentMethod;
  AddressModel? _selectedAddress;
  bool _isLoading = false;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final userProvider = context.read<UserProvider>();
      if (userProvider.currentUser != null) {
        if (userProvider.currentUser!.addresses.isNotEmpty) {
          _selectedAddress = userProvider.currentUser!.addresses.firstWhere(
            (a) => a.isDefault,
            orElse: () => userProvider.currentUser!.addresses.first,
          );
        }
        if (userProvider.currentUser!.paymentMethods.isNotEmpty) {
          _selectedPaymentMethod = userProvider.currentUser!.paymentMethods
              .firstWhere(
                (p) => p.isDefault,
                orElse: () => userProvider.currentUser!.paymentMethods.first,
              );
        } else {
          _selectedPaymentMethod = _demoPayment;
        }
      } else {
        _selectedPaymentMethod = _demoPayment;
      }
      _initialized = true;
    }
  }

  Future<void> _placeOrder(BuildContext context) async {
    final cartProvider = context.read<CartProvider>();
    final authProvider = context.read<AuthProvider>();
    final orderProvider = context.read<OrderProvider>();

    if (cartProvider.items.isEmpty) return;

    setState(() => _isLoading = true);

    try {
      final userId = authProvider.user?.uid ?? 'guest';

      final orderItems = cartProvider.items
          .map(
            (item) => OrderItem(
              productId: item.product.id,
              productName: item.product.name,
              price: item.product.price,
              quantity: item.quantity,
              size: item.size,
            ),
          )
          .toList();

      final order = OrderModel(
        id: '', // Will be set by Firestore
        userId: userId,
        items: orderItems,
        totalAmount: cartProvider.totalPrice,
        address: _selectedAddress != null
            ? '${_selectedAddress!.name}, ${_selectedAddress!.street}, ${_selectedAddress!.city}, ${_selectedAddress!.zip}'
            : 'Guest Address',
        paymentMethod: _selectedPaymentMethod != null
            ? '${_selectedPaymentMethod!.cardType} ****${_selectedPaymentMethod!.cardNumberLast4}'
            : 'Not Selected',
        timestamp: DateTime.now(),
      );

      await orderProvider.placeOrder(order);
      cartProvider.clearCart();

      if (context.mounted) {
        _showSuccessDialog(context);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to place order: $e')));
      }
    } finally {
      if (context.mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    final cartProvider = context.watch<CartProvider>();

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(title: const Text('CHECKOUT'), centerTitle: true),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.black))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(
                    context,
                    'SHIPPING ADDRESS',
                    onEdit: () async {
                      final result = await Navigator.pushNamed(
                        context,
                        AppRoutes.addresses,
                        arguments: true, // isSelectionMode
                      );
                      if (result != null && result is AddressModel) {
                        setState(() => _selectedAddress = result);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: Colors.black54,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            _selectedAddress != null
                                ? '${_selectedAddress!.name}\n${_selectedAddress!.street}, ${_selectedAddress!.city}'
                                : 'No address selected',
                            style: theme.textTheme.bodyLarge,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  _buildSectionHeader(
                    context,
                    'PAYMENT METHOD',
                    onEdit: () async {
                      final result = await Navigator.pushNamed(
                        context,
                        AppRoutes.payment,
                        arguments: true, // isSelectionMode
                      );
                      if (result != null && result is PaymentMethodModel) {
                        setState(() => _selectedPaymentMethod = result);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.credit_card, color: Colors.black54),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            _selectedPaymentMethod != null
                                ? '${_selectedPaymentMethod!.cardType} ending in ${_selectedPaymentMethod!.cardNumberLast4}'
                                : 'No payment method selected',
                            style: theme.textTheme.bodyLarge,
                          ),
                        ),
                        if (_selectedPaymentMethod != null)
                          const Icon(
                            Icons.check_circle,
                            color: Color(0xFF00322A),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 48),

                  Text(
                    'ORDER SUMMARY',
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildSummaryRow(
                    'Subtotal',
                    'LKR ${cartProvider.totalPrice.toStringAsFixed(2)}',
                  ),
                  _buildSummaryRow('Shipping', 'Free'),
                  const Divider(height: 48),
                  _buildSummaryRow(
                    'Total',
                    'LKR ${cartProvider.totalPrice.toStringAsFixed(2)}',
                    isBold: true,
                  ),
                ],
              ),
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: ElevatedButton(
            onPressed:
                (_isLoading ||
                    _selectedAddress == null ||
                    _selectedPaymentMethod == null)
                ? null
                : () => _placeOrder(context),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 20),
            ),
            child: _isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    _selectedAddress == null
                        ? 'SELECT ADDRESS TO CONTINUE'
                        : (_selectedPaymentMethod == null
                              ? 'SELECT PAYMENT TO CONTINUE'
                              : 'PLACE ORDER'),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title, {
    required VoidCallback onEdit,
  }) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: theme.textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        TextButton(
          onPressed: onEdit,
          child: const Text(
            'Change',
            style: TextStyle(
              color: Colors.black54,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 18 : 16,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 18 : 16,
              color: isBold ? const Color(0xFF00322A) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 24),
              const Icon(
                Icons.check_circle_outline,
                size: 80,
                color: Color(0xFF00E5BC),
              ),
              const SizedBox(height: 24),
              Text(
                'ORDER PLACED!',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Your items will be shipped shortly.\nThank you for shopping with us.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(ctx).pop(); // close dialog
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.home,
                      (route) => false,
                    );
                  },
                  child: const Text('BACK TO HOME'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
