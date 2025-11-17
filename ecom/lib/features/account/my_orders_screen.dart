import 'package:flutter/material.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_colors.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      _OrderItem(
        id: '#1001',
        date: '12 Nov 2025',
        total: 4200,
        status: 'Delivered',
      ),
      _OrderItem(
        id: '#1002',
        date: '10 Nov 2025',
        total: 3200,
        status: 'Processing',
      ),
      _OrderItem(
        id: '#1003',
        date: '5 Nov 2025',
        total: 2100,
        status: 'Cancelled',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
      ),
      body: orders.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.receipt_long_outlined,
                      size: 56,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No orders yet',
                      style: AppTextStyles.h1.copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Start shopping and your orders will appear here.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body,
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                final statusColor = _statusColor(order.status);

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    title: Text(
                      'Order ${order.id}',
                      style: AppTextStyles.h1.copyWith(fontSize: 16),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        order.date,
                        style: AppTextStyles.body.copyWith(fontSize: 13),
                      ),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'KES ${order.total.toStringAsFixed(0)}',
                          style: AppTextStyles.h1.copyWith(fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            order.status,
                            style: AppTextStyles.body.copyWith(
                              fontSize: 11,
                              color: statusColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      // Later: open order details page
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Order details screen not implemented yet.',
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Delivered':
        return Colors.green;
      case 'Processing':
        return AppColors.primary;
      case 'Cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}

class _OrderItem {
  final String id;
  final String date;
  final double total;
  final String status;

  _OrderItem({
    required this.id,
    required this.date,
    required this.total,
    required this.status,
  });
}
