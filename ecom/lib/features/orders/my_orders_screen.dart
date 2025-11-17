import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/app_text_styles.dart';
import '../../config/app_colors.dart';
import '../../state/app_state.dart';
import '../../common/models/order.dart' as order_model; // alias to avoid conflicts

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Color _statusColor(order_model.OrderStatus status) {
    switch (status) {
      case order_model.OrderStatus.accepted:
        return Colors.green;
      case order_model.OrderStatus.rejected:
        return Colors.red;
      case order_model.OrderStatus.pending:
      default:
        return Colors.orange;
    }
  }

  String _statusText(order_model.OrderStatus status) {
    switch (status) {
      case order_model.OrderStatus.accepted:
        return 'Accepted';
      case order_model.OrderStatus.rejected:
        return 'Rejected';
      case order_model.OrderStatus.pending:
      default:
        return 'Pending';
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    // This is List<_SimpleOrder> (or whatever you return in AppState)
    final allOrders = appState.myOrders;

    final active = allOrders
        .where((o) => o.status == order_model.OrderStatus.pending)
        .toList();
    final completed = allOrders
        .where((o) => o.status == order_model.OrderStatus.accepted)
        .toList();
    final cancelled = allOrders
        .where((o) => o.status == order_model.OrderStatus.rejected)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: Colors.grey,
          indicatorColor: AppColors.primary,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'Completed'),
            Tab(text: 'Cancelled'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _OrdersList(
            orders: active,
            emptyText: 'No active orders',
            statusColor: _statusColor,
            statusText: _statusText,
          ),
          _OrdersList(
            orders: completed,
            emptyText: 'No completed orders',
            statusColor: _statusColor,
            statusText: _statusText,
          ),
          _OrdersList(
            orders: cancelled,
            emptyText: 'No cancelled orders',
            statusColor: _statusColor,
            statusText: _statusText,
          ),
        ],
      ),
    );
  }
}

class _OrdersList extends StatelessWidget {
  // NOTE: we accept a generic List so List<_SimpleOrder> is OK
  final List orders;
  final String emptyText;
  final Color Function(order_model.OrderStatus) statusColor;
  final String Function(order_model.OrderStatus) statusText;

  const _OrdersList({
    required this.orders,
    required this.emptyText,
    required this.statusColor,
    required this.statusText,
  });

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return Center(
        child: Text(
          emptyText,
          style: AppTextStyles.body,
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final dynamic order = orders[index]; // _SimpleOrder (dynamic)

        final status = order.status as order_model.OrderStatus;
        final color = statusColor(status);
        final statusLabel = statusText(status);

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                blurRadius: 8,
                color: Colors.black.withOpacity(0.03),
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order ID + status pill
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Order #${order.id}',
                    style: AppTextStyles.h2.copyWith(fontSize: 14),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      statusLabel,
                      style: TextStyle(
                        color: color,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Items + total
              Text(
                '${order.items.length} items  •  \$${order.total.toStringAsFixed(2)}',
                style: AppTextStyles.body.copyWith(fontSize: 12),
              ),
              const SizedBox(height: 4),

              Text(
                'Placed on ${order.createdAt}',
                style: AppTextStyles.body.copyWith(
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 4),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    // later: navigate to order details page
                  },
                  child: const Text('View Details'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
