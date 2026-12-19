import 'package:flutter/material.dart';

import 'models.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.username,
    required this.role,
    required this.inventory,
    required this.onLogout,
  });

  final String username;
  final Role role;
  final Inventory inventory;
  final VoidCallback onLogout;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selected = 0;
  bool get _isAdmin => widget.role == Role.admin;

  void _select(int index) {
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    if (index == 2 && !_isAdmin) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Kelola Stok hanya dapat diakses Admin.')),
      );
      return;
    }
    setState(() => _selected = index);
  }

  void _adjust(StockItem item, int delta) {
    if (!_isAdmin || item.quantity + delta < 0) return;
    setState(() => item.quantity += delta);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = widget.inventory.items;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).removeCurrentSnackBar();
              widget.onLogout();
            },
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: theme.colorScheme.primaryContainer,
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person_outline)),
                title: Text('Halo, ${widget.username}!'),
                subtitle: Text('Status: ${widget.role.label}'),
              ),
            ),
            Expanded(
              // Widget panel adalah padanan fragment pada Flutter: konten
              // berganti di dalam Dashboard tanpa membuka layar baru.
              child: IndexedStack(
                index: _selected,
                children: [
                  _SummaryPanel(items: items),
                  _InventoryPanel(items: items),
                  if (_isAdmin)
                    _StockPanel(items: items, onAdjust: _adjust)
                  else
                    const SizedBox.shrink(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selected,
        onDestinationSelected: _select,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Ringkasan',
          ),
          const NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Inventaris',
          ),
          NavigationDestination(
            icon: Icon(_isAdmin ? Icons.tune : Icons.lock_outline),
            label: 'Kelola Stok',
          ),
        ],
      ),
    );
  }
}

class _SummaryPanel extends StatelessWidget {
  const _SummaryPanel({required this.items});

  final List<StockItem> items;

  @override
  Widget build(BuildContext context) {
    final total = items.fold(0, (sum, item) => sum + item.quantity);
    final low = items.where((item) => item.quantity <= 2).length;
    return _Panel(
      title: 'Ringkasan inventaris',
      subtitle: 'Pantau jumlah perlengkapan kampus.',
      children: [
        _Metric(
          icon: Icons.category_outlined,
          label: 'Jenis barang',
          value: items.length,
        ),
        _Metric(
          icon: Icons.inventory_outlined,
          label: 'Total unit tersedia',
          value: total,
        ),
        _Metric(
          icon: Icons.warning_amber,
          label: 'Jenis dengan stok menipis (≤ 2 unit)',
          value: low,
        ),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(label),
        trailing: Text('$value'),
      ),
    );
  }
}

class _InventoryPanel extends StatelessWidget {
  const _InventoryPanel({required this.items});

  final List<StockItem> items;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      title: 'Daftar barang',
      subtitle: 'Lihat stok setiap perlengkapan.',
      children: [
        for (final item in items)
          Card(
            child: ListTile(
              title: Text(item.name),
              subtitle: Text(item.category),
              trailing: Text('${item.quantity} unit'),
            ),
          ),
      ],
    );
  }
}

class _StockPanel extends StatelessWidget {
  const _StockPanel({required this.items, required this.onAdjust});

  final List<StockItem> items;
  final void Function(StockItem, int) onAdjust;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      title: 'Pengelolaan stok',
      subtitle: 'Tambah atau kurangi stok satu unit per klik.',
      children: [
        for (final item in items)
          Card(
            child: ListTile(
              title: Text(item.name),
              subtitle: Text('${item.quantity} unit'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: item.quantity > 0
                        ? () => onAdjust(item, -1)
                        : null,
                    tooltip: 'Kurangi ${item.name}',
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  IconButton(
                    onPressed: () => onAdjust(item, 1),
                    tooltip: 'Tambah ${item.name}',
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ListView(
      primary: false,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(subtitle),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }
}
