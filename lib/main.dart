import 'package:flutter/material.dart';

void main() => runApp(const PiposmartApp());

class PiposmartApp extends StatelessWidget {
  const PiposmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Piposmart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F3F3),
        colorScheme: ColorScheme.fromSeed(seedColor: Pipo.red),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Pipo.red,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

class Pipo {
  static const red = Color(0xFFC90000);
  static const deepRed = Color(0xFFA90000);
  static const paleRed = Color(0xFFFFEEEE);
  static const green = Color(0xFF35A853);
  static const yellow = Color(0xFFFFC928);
  static const blue = Color(0xFF2196D2);
  static const purple = Color(0xFF7737B8);
  static const ink = Color(0xFF303030);
  static const muted = Color(0xFF858585);
  static const bg = Color(0xFFF2F2F2);
}

class Customer {
  String name;
  String phone;
  String address;
  Customer({required this.name, required this.phone, required this.address});
}

class LaundryOrder {
  String id;
  Customer customer;
  String service;
  double weight;
  int price;
  String status;
  DateTime date;

  LaundryOrder({
    required this.id,
    required this.customer,
    required this.service,
    required this.weight,
    required this.price,
    this.status = 'Diterima',
    DateTime? date,
  }) : date = date ?? DateTime.now();
}

class Expense {
  String title;
  int amount;
  DateTime date;
  Expense({required this.title, required this.amount, DateTime? date})
      : date = date ?? DateTime.now();
}

String rupiah(int value) {
  final raw = value.toString();
  return 'Rp ${raw.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.')}';
}

String shortDate(DateTime date) {
  const m = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
  return '${date.day.toString().padLeft(2, '0')}-${m[date.month - 1]}-${date.year}';
}

void toast(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
  );
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool hide = true;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Pipo.red, Pipo.deepRed],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Container(
                  padding: const EdgeInsets.all(26),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const CircleAvatar(
                        radius: 38,
                        backgroundColor: Pipo.paleRed,
                        child: Icon(Icons.local_laundry_service_rounded, color: Pipo.red, size: 42),
                      ),
                      const SizedBox(height: 14),
                      const Text('PIPOSMART', textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900, color: Pipo.red, letterSpacing: 1.2)),
                      const Text('Laundry Management System', textAlign: TextAlign.center,
                        style: TextStyle(color: Pipo.muted)),
                      const SizedBox(height: 30),
                      const Text('Selamat Datang', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      const Text('Masuk untuk mengelola outlet laundry Anda.', style: TextStyle(color: Pipo.muted)),
                      const SizedBox(height: 22),
                      TextField(
                        controller: email,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.email_outlined),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: password,
                        obscureText: hide,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            onPressed: () => setState(() => hide = !hide),
                            icon: Icon(hide ? Icons.visibility_off : Icons.visibility),
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Pipo.red,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          onPressed: () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const PiposmartShell()),
                          ),
                          child: const Text('MASUK', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text('Powered by Piposmart', textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11, color: Pipo.muted)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PiposmartShell extends StatefulWidget {
  const PiposmartShell({super.key});
  @override
  State<PiposmartShell> createState() => _PiposmartShellState();
}

class _PiposmartShellState extends State<PiposmartShell> {
  int tab = 0;
  final customers = <Customer>[
    Customer(name: 'Andi Saputra', phone: '081234567890', address: 'Batam Center'),
    Customer(name: 'Siti Rahma', phone: '082345678901', address: 'Batu Aji'),
    Customer(name: 'Budi Santoso', phone: '083456789012', address: 'Nagoya'),
  ];
  final orders = <LaundryOrder>[];
  final expenses = <Expense>[];

  int get revenue => orders.where((o) => o.status == 'Selesai').fold(0, (s, o) => s + o.price);
  int get totalExpense => expenses.fold(0, (s, e) => s + e.amount);

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeTab(
        customers: customers,
        orders: orders,
        expenses: expenses,
        revenue: revenue,
        totalExpense: totalExpense,
        onNavigate: (index) => setState(() => tab = index),
        onOpen: (page) => Navigator.push(context, MaterialPageRoute(builder: (_) => page)).then((_) => setState(() {})),
      ),
      TransactionsTab(orders: orders, customers: customers, onChanged: () => setState(() {})),
      const ScanTab(),
      StatusTab(orders: orders, onChanged: () => setState(() {})),
      AccountTab(onLogout: () => Navigator.pushAndRemoveUntil(
        context, MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false,
      )),
    ];

    return Scaffold(
      body: SafeArea(child: IndexedStack(index: tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        height: 66,
        selectedIndex: tab,
        onDestinationSelected: (value) => setState(() => tab = value),
        backgroundColor: Colors.white,
        indicatorColor: Pipo.paleRed,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home, color: Pipo.red), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long, color: Pipo.red), label: 'Transaksi'),
          NavigationDestination(icon: Icon(Icons.qr_code_scanner), selectedIcon: Icon(Icons.qr_code_scanner, color: Pipo.red), label: 'Scan'),
          NavigationDestination(icon: Icon(Icons.track_changes_outlined), selectedIcon: Icon(Icons.track_changes, color: Pipo.red), label: 'Status'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person, color: Pipo.red), label: 'Akun'),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  final List<Customer> customers;
  final List<LaundryOrder> orders;
  final List<Expense> expenses;
  final int revenue;
  final int totalExpense;
  final ValueChanged<int> onNavigate;
  final ValueChanged<Widget> onOpen;

  const HomeTab({
    super.key, required this.customers, required this.orders, required this.expenses,
    required this.revenue, required this.totalExpense, required this.onNavigate, required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final completed = orders.where((o) => o.status == 'Selesai').length;
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          decoration: const BoxDecoration(
            color: Pipo.red,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(backgroundColor: Colors.white24, child: Icon(Icons.storefront, color: Colors.white)),
                  const SizedBox(width: 11),
                  const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Piposmart', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('Owner • Outlet Laundry', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ])),
                  IconButton(onPressed: () => toast(context, 'Belum ada notifikasi.'), icon: const Icon(Icons.notifications_none, color: Colors.white)),
                ],
              ),
              const SizedBox(height: 17),
              const Text('Hai, selamat datang!', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
              const Text('Semangat tingkatkan omzet outlet hari ini.', style: TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
                child: Row(children: [
                  _headerPill('Keuangan', true),
                  _headerPill('Ringkasan', false),
                  _headerPill('Outlet', false),
                ]),
              ),
            ],
          ),
        ),
        Transform.translate(
          offset: const Offset(0, -1),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Column(children: [
              Row(children: [
                Expanded(child: _financeTile('Pendapatan Bersih', rupiah(revenue), Icons.account_balance_wallet, const Color(0xFFE5F4E6))),
                const SizedBox(width: 9),
                Expanded(child: _financeTile('Penjualan', rupiah(revenue), Icons.bar_chart, const Color(0xFFFFF4D9))),
              ]),
              const SizedBox(height: 9),
              Row(children: [
                Expanded(child: _financeTile('Pengeluaran', rupiah(totalExpense), Icons.payments_outlined, const Color(0xFFE5F2FF))),
                const SizedBox(width: 9),
                Expanded(child: _financeTile('Pelanggan', '${customers.length}', Icons.people_outline, const Color(0xFFFFE8EE))),
              ]),
            ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 13, 16, 8),
          child: GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 18,
            crossAxisSpacing: 8,
            childAspectRatio: .82,
            children: [
              _homeMenu(context, 'Pesanan', Icons.local_laundry_service, const Color(0xFF3B9EDB), () => onNavigate(1)),
              _homeMenu(context, 'Layanan', Icons.local_offer, const Color(0xFF21A5C5), () => onOpen(const ServicesScreen())),
              _homeMenu(context, 'Pelanggan', Icons.people, const Color(0xFFD95A55), () => onOpen(CustomersScreen(customers: customers))),
              _homeMenu(context, 'Karyawan', Icons.groups, const Color(0xFF777777), () => onOpen(const EmployeesScreen())),
              _homeMenu(context, 'Tambah Outlet', Icons.store, const Color(0xFFE66D77), () => toast(context, 'Fitur outlet belum tersedia.')),
              _homeMenu(context, 'Pengeluaran', Icons.payments, const Color(0xFF22A6A1), () => onOpen(ExpensesScreen(expenses: expenses))),
              _homeMenu(context, 'Laporan Usaha', Icons.analytics, const Color(0xFF2B9B73), () => onOpen(ReportsScreen(orders: orders, expenses: expenses, customers: customers))),
              _homeMenu(context, 'Lihat Semua', Icons.apps, const Color(0xFF555555), () => onOpen(AllFeaturesScreen(customers: customers, orders: orders, expenses: expenses))),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 25),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Expanded(child: Text('Ringkasan Pesanan', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
              TextButton(onPressed: () => onNavigate(3), child: const Text('Lihat status')),
            ]),
            Row(children: [
              Expanded(child: _miniCount('Total Pesanan', '${orders.length}', Pipo.blue)),
              const SizedBox(width: 8),
              Expanded(child: _miniCount('Selesai', '$completed', Pipo.green)),
            ]),
          ]),
        ),
      ],
    );
  }

  Widget _headerPill(String label, bool active) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: active ? Pipo.paleRed : Colors.white, borderRadius: BorderRadius.circular(24)),
      child: Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: active ? FontWeight.bold : FontWeight.normal, color: active ? Pipo.red : Pipo.ink)),
    ),
  );

  Widget _financeTile(String title, String value, IconData icon, Color color) => Container(
    padding: const EdgeInsets.all(11),
    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
    child: Row(children: [
      Icon(icon, size: 23, color: Pipo.muted),
      const SizedBox(width: 7),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: Pipo.muted)),
        const SizedBox(height: 4),
        Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
      ])),
    ]),
  );

  Widget _homeMenu(BuildContext context, String label, IconData icon, Color color, VoidCallback action) => InkWell(
    onTap: action,
    borderRadius: BorderRadius.circular(12),
    child: Column(children: [
      Container(
        width: 48, height: 48,
        decoration: BoxDecoration(color: color.withValues(alpha: .13), borderRadius: BorderRadius.circular(15)),
        child: Icon(icon, color: color, size: 26),
      ),
      const SizedBox(height: 7),
      Text(label, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500)),
    ]),
  );

  Widget _miniCount(String title, String value, Color color) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(13)),
    child: Row(children: [
      CircleAvatar(radius: 17, backgroundColor: color.withValues(alpha: .13), child: Icon(Icons.receipt_long, color: color, size: 18)),
      const SizedBox(width: 9),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(fontSize: 10, color: Pipo.muted)),
      ])),
    ]),
  );
}

class TransactionsTab extends StatefulWidget {
  final List<LaundryOrder> orders;
  final List<Customer> customers;
  final VoidCallback onChanged;
  const TransactionsTab({super.key, required this.orders, required this.customers, required this.onChanged});
  @override
  State<TransactionsTab> createState() => _TransactionsTabState();
}

class _TransactionsTabState extends State<TransactionsTab> {
  String filter = 'Semua';
  final search = TextEditingController();

  @override
  void dispose() { search.dispose(); super.dispose(); }

  Color statusColor(String status) {
    switch (status) {
      case 'Selesai': return Pipo.green;
      case 'Diproses': return Pipo.blue;
      case 'Siap diambil': return Pipo.yellow;
      default: return Pipo.purple;
    }
  }

  Future<void> addOrder() async {
    if (widget.customers.isEmpty) {
      toast(context, 'Tambahkan pelanggan terlebih dahulu.');
      return;
    }
    final order = await Navigator.push<LaundryOrder>(
      context,
      MaterialPageRoute(builder: (_) => AddOrderScreen(customers: widget.customers, number: widget.orders.length + 1)),
    );
    if (order != null) {
      setState(() => widget.orders.insert(0, order));
      widget.onChanged();
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = widget.orders.where((o) {
      final matches = filter == 'Semua' || o.status == filter;
      final q = search.text.toLowerCase();
      return matches && (o.customer.name.toLowerCase().contains(q) || o.id.toLowerCase().contains(q));
    }).toList();

    return Column(children: [
      Container(
        color: Pipo.red,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
        child: Column(children: [
          Row(children: [
            const Expanded(child: Text('Transaksi Outlet', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold))),
            IconButton(onPressed: addOrder, icon: const Icon(Icons.add_circle_outline, color: Colors.white)),
          ]),
          TextField(
            controller: search,
            onChanged: (_) => setState(() {}),
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Cari transaksi',
              hintStyle: const TextStyle(color: Colors.white70),
              prefixIcon: const Icon(Icons.search, color: Colors.white),
              filled: true,
              fillColor: Colors.white.withValues(alpha: .15),
              contentPadding: const EdgeInsets.symmetric(vertical: 4),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
        ]),
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        child: Row(children: [
          for (final item in ['Semua', 'Diterima', 'Diproses', 'Siap diambil', 'Selesai'])
            Padding(
              padding: const EdgeInsets.only(right: 7),
              child: ChoiceChip(
                label: Text(item),
                selected: filter == item,
                onSelected: (_) => setState(() => filter = item),
                selectedColor: Pipo.red,
                labelStyle: TextStyle(color: filter == item ? Colors.white : Pipo.ink, fontSize: 11),
                side: BorderSide(color: filter == item ? Pipo.red : Colors.black12),
              ),
            ),
        ]),
      ),
      Expanded(
        child: filtered.isEmpty
            ? const EmptyState(icon: Icons.receipt_long, title: 'Belum ada transaksi', subtitle: 'Tekan tombol + untuk menambahkan transaksi.')
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final order = filtered[index];
                  final color = statusColor(order.status);
                  return Card(
                    color: Colors.white,
                    elevation: 1,
                    margin: const EdgeInsets.only(bottom: 11),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Expanded(child: Text(order.id, style: const TextStyle(color: Pipo.red, fontWeight: FontWeight.bold, fontSize: 12))),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                            decoration: BoxDecoration(color: color.withValues(alpha: .15), borderRadius: BorderRadius.circular(20)),
                            child: Text(order.status, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
                          ),
                        ]),
                        const SizedBox(height: 10),
                        Text(order.customer.name.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        Text('${order.service} • ${order.weight} Kg', style: const TextStyle(color: Pipo.muted, fontSize: 12)),
                        const SizedBox(height: 11),
                        const Divider(height: 1),
                        const SizedBox(height: 9),
                        Row(children: [
                          Expanded(child: Text(shortDate(order.date), style: const TextStyle(fontSize: 10, color: Pipo.muted))),
                          Text(rupiah(order.price), style: const TextStyle(color: Pipo.red, fontWeight: FontWeight.bold)),
                          PopupMenuButton<String>(
                            padding: EdgeInsets.zero,
                            onSelected: (value) {
                              setState(() => order.status = value);
                              widget.onChanged();
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(value: 'Diterima', child: Text('Diterima')),
                              PopupMenuItem(value: 'Diproses', child: Text('Diproses')),
                              PopupMenuItem(value: 'Siap diambil', child: Text('Siap diambil')),
                              PopupMenuItem(value: 'Selesai', child: Text('Selesai')),
                            ],
                            icon: const Icon(Icons.more_vert, size: 19),
                          ),
                        ]),
                      ]),
                    ),
                  );
                },
              ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: addOrder,
            icon: const Icon(Icons.add),
            label: const Text('Tambah Transaksi'),
            style: ElevatedButton.styleFrom(backgroundColor: Pipo.red, foregroundColor: Colors.white),
          ),
        ),
      ),
    ]);
  }
}

class AddOrderScreen extends StatefulWidget {
  final List<Customer> customers;
  final int number;
  const AddOrderScreen({super.key, required this.customers, required this.number});
  @override
  State<AddOrderScreen> createState() => _AddOrderScreenState();
}

class _AddOrderScreenState extends State<AddOrderScreen> {
  final formKey = GlobalKey<FormState>();
  final weight = TextEditingController();
  Customer? customer;
  String service = 'Cuci + Setrika';
  final prices = {'Cuci Kering': 7000, 'Cuci + Setrika': 10000, 'Express': 15000, 'Setrika Saja': 6000};
  int get total => ((double.tryParse(weight.text.replaceAll(',', '.')) ?? 0) * (prices[service] ?? 0)).round();

  @override
  void initState() { super.initState(); customer = widget.customers.first; }
  @override
  void dispose() { weight.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Transaksi')),
      body: Form(
        key: formKey,
        child: ListView(padding: const EdgeInsets.all(18), children: [
          const Text('Informasi Pesanan', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 18),
          DropdownButtonFormField<Customer>(
            initialValue: customer,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Pilih pelanggan', border: OutlineInputBorder()),
            items: widget.customers.map((c) => DropdownMenuItem(value: c, child: Text(c.name))).toList(),
            onChanged: (v) => setState(() => customer = v),
            validator: (v) => v == null ? 'Pilih pelanggan' : null,
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: service,
            decoration: const InputDecoration(labelText: 'Jenis layanan', border: OutlineInputBorder()),
            items: prices.keys.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
            onChanged: (v) => setState(() => service = v ?? service),
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: weight,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Berat cucian (Kg)', border: OutlineInputBorder()),
            onChanged: (_) => setState(() {}),
            validator: (v) {
              final n = double.tryParse((v ?? '').replaceAll(',', '.'));
              return n == null || n <= 0 ? 'Masukkan berat yang valid' : null;
            },
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(color: Pipo.paleRed, borderRadius: BorderRadius.circular(13)),
            child: Column(children: [
              _priceLine('Harga per Kg', rupiah(prices[service] ?? 0)),
              _priceLine('Berat', '${weight.text.isEmpty ? '0' : weight.text} Kg'),
              const Divider(),
              _priceLine('Total', rupiah(total), bold: true),
            ]),
          ),
          const SizedBox(height: 22),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Pipo.red, foregroundColor: Colors.white, padding: const EdgeInsets.all(15)),
            onPressed: () {
              if (!formKey.currentState!.validate() || customer == null) return;
              final order = LaundryOrder(
                id: 'TR${widget.number.toString().padLeft(4, '0')}',
                customer: customer!,
                service: service,
                weight: double.parse(weight.text.replaceAll(',', '.')),
                price: total,
              );
              Navigator.pop(context, order);
            },
            child: const Text('Simpan Transaksi'),
          ),
        ]),
      ),
    );
  }

  Widget _priceLine(String label, String value, {bool bold = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(children: [
      Expanded(child: Text(label, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal))),
      Text(value, style: TextStyle(fontWeight: FontWeight.bold, color: bold ? Pipo.red : Pipo.ink)),
    ]),
  );
}

class StatusTab extends StatelessWidget {
  final List<LaundryOrder> orders;
  final VoidCallback onChanged;
  const StatusTab({super.key, required this.orders, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final done = orders.where((o) => o.status == 'Selesai').length;
    final late = orders.where((o) => o.status != 'Selesai' && DateTime.now().difference(o.date).inDays > 2).length;
    final pending = orders.where((o) => o.status != 'Selesai').length;
    return Column(children: [
      Container(
        width: double.infinity,
        color: Pipo.red,
        padding: const EdgeInsets.fromLTRB(18, 19, 18, 22),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Status Orderan', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text('Hai, berikut ringkasan pesanan outlet Anda.', style: TextStyle(color: Colors.white70, fontSize: 12)),
        ]),
      ),
      Expanded(
        child: ListView(
          padding: const EdgeInsets.all(14),
          children: [
            _statusBanner(context, 'Selesai', done, Pipo.purple, Icons.local_laundry_service, 'Pesanan yang telah diselesaikan'),
            _statusBanner(context, 'Terlambat', late, Pipo.red, Icons.warning_amber_rounded, 'Pesanan melewati estimasi 2 hari'),
            _statusBanner(context, 'Harus Selesai', pending, const Color(0xFFE8B93E), Icons.schedule, 'Pesanan yang masih berjalan'),
            const SizedBox(height: 10),
            const Text('Daftar pesanan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            if (orders.isEmpty)
              const EmptyState(icon: Icons.checklist, title: 'Belum ada pesanan', subtitle: 'Pesanan yang dibuat akan tampil di sini.')
            else
              ...orders.map((o) => Card(
                color: Colors.white,
                child: ListTile(
                  title: Text(o.customer.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${o.id} • ${o.service}'),
                  trailing: PopupMenuButton<String>(
                    onSelected: (v) { o.status = v; onChanged(); },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'Diterima', child: Text('Diterima')),
                      PopupMenuItem(value: 'Diproses', child: Text('Diproses')),
                      PopupMenuItem(value: 'Siap diambil', child: Text('Siap diambil')),
                      PopupMenuItem(value: 'Selesai', child: Text('Selesai')),
                    ],
                  ),
                ),
              )),
          ],
        ),
      ),
    ]);
  }

  Widget _statusBanner(BuildContext context, String title, int count, Color color, IconData icon, String subtitle) {
    return Container(
      height: 112,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
      child: Stack(children: [
        Positioned(right: 15, top: 15, child: Icon(icon, size: 75, color: Colors.white.withValues(alpha: .20))),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('$count', style: const TextStyle(color: Colors.white, fontSize: 29, fontWeight: FontWeight.bold)),
            Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 10)),
          ]),
        ),
      ]),
    );
  }
}

class ScanTab extends StatelessWidget {
  const ScanTab({super.key});
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 125, height: 125,
          decoration: BoxDecoration(color: Pipo.paleRed, borderRadius: BorderRadius.circular(28)),
          child: const Icon(Icons.qr_code_scanner, color: Pipo.red, size: 75),
        ),
        const SizedBox(height: 20),
        const Text('Scan Transaksi', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Fitur pemindaian QR akan dihubungkan pada tahap integrasi berikutnya.', textAlign: TextAlign.center, style: TextStyle(color: Pipo.muted)),
        const SizedBox(height: 18),
        ElevatedButton.icon(
          onPressed: () => toast(context, 'Modul kamera/QR belum diintegrasikan.'),
          icon: const Icon(Icons.camera_alt),
          label: const Text('Mulai Scan'),
          style: ElevatedButton.styleFrom(backgroundColor: Pipo.red, foregroundColor: Colors.white),
        ),
      ]),
    ),
  );
}

class AccountTab extends StatelessWidget {
  final VoidCallback onLogout;
  const AccountTab({super.key, required this.onLogout});
  @override
  Widget build(BuildContext context) => ListView(
    padding: EdgeInsets.zero,
    children: [
      Container(
        padding: const EdgeInsets.fromLTRB(20, 25, 20, 25),
        decoration: const BoxDecoration(color: Pipo.red, borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))),
        child: const Row(children: [
          CircleAvatar(radius: 30, backgroundColor: Colors.white24, child: Icon(Icons.person, color: Colors.white, size: 34)),
          SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Piposmart Digital', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
            Text('Owner • Mewing Laundry', style: TextStyle(color: Colors.white70, fontSize: 12)),
            SizedBox(height: 6),
            Text('Membership: 0 Hari', style: TextStyle(color: Colors.white, fontSize: 11)),
          ])),
          Icon(Icons.notifications_active_outlined, color: Colors.white),
        ]),
      ),
      Container(
        margin: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
        child: Column(children: [
          _accountItem(context, Icons.person_outline, 'Profil Saya', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()))),
          _accountItem(context, Icons.print_outlined, 'Printer & Nota', () => toast(context, 'Pengaturan printer belum tersedia.')),
          _accountItem(context, Icons.lock_outline, 'Ganti Password', () => toast(context, 'Fitur ganti password belum tersedia.')),
          _accountItem(context, Icons.star_border, 'Berikan Ulasan', () => toast(context, 'Terima kasih atas dukungan Anda.')),
          _accountItem(context, Icons.description_outlined, 'Syarat dan Ketentuan', () => toast(context, 'Informasi belum tersedia.')),
          _accountItem(context, Icons.privacy_tip_outlined, 'Kebijakan Privasi', () => toast(context, 'Informasi belum tersedia.')),
          _accountItem(context, Icons.info_outline, 'Tentang Kami', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()))),
          _accountItem(context, Icons.share_outlined, 'Bagikan Aplikasi', () => toast(context, 'Terima kasih telah membagikan Piposmart.')),
        ]),
      ),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 18),
        child: Text('Piposmart • Versi 1.0.0', style: TextStyle(color: Pipo.muted, fontSize: 11)),
      ),
      Padding(
        padding: const EdgeInsets.all(14),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: onLogout,
            icon: const Icon(Icons.logout),
            label: const Text('KELUAR'),
            style: ElevatedButton.styleFrom(backgroundColor: Pipo.red, foregroundColor: Colors.white),
          ),
        ),
      ),
    ],
  );

  Widget _accountItem(BuildContext context, IconData icon, String title, VoidCallback action) => ListTile(
    dense: true,
    leading: Icon(icon, color: Pipo.red),
    title: Text(title, style: const TextStyle(fontSize: 13)),
    trailing: const Icon(Icons.chevron_right, color: Pipo.muted, size: 19),
    onTap: action,
  );
}

class CustomersScreen extends StatefulWidget {
  final List<Customer> customers;
  const CustomersScreen({super.key, required this.customers});
  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  final search = TextEditingController();
  @override
  void dispose() { search.dispose(); super.dispose(); }

  Future<void> customerDialog({Customer? customer}) async {
    final name = TextEditingController(text: customer?.name ?? '');
    final phone = TextEditingController(text: customer?.phone ?? '');
    final address = TextEditingController(text: customer?.address ?? '');
    final key = GlobalKey<FormState>();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(customer == null ? 'Tambah Pelanggan' : 'Edit Pelanggan'),
        content: Form(
          key: key,
          child: SizedBox(
            width: 400,
            child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextFormField(controller: name, decoration: const InputDecoration(labelText: 'Nama lengkap', border: OutlineInputBorder()), validator: (v) => v == null || v.trim().isEmpty ? 'Nama wajib diisi' : null),
              const SizedBox(height: 10),
              TextFormField(controller: phone, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Nomor telepon', border: OutlineInputBorder()), validator: (v) => v == null || !RegExp(r'^[0-9]{10,15}$').hasMatch(v.trim()) ? 'Masukkan 10-15 digit nomor' : null),
              const SizedBox(height: 10),
              TextFormField(controller: address, maxLines: 2, decoration: const InputDecoration(labelText: 'Alamat', border: OutlineInputBorder()), validator: (v) => v == null || v.trim().isEmpty ? 'Alamat wajib diisi' : null),
            ])),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Pipo.red, foregroundColor: Colors.white),
            onPressed: () {
              if (!key.currentState!.validate()) return;
              if (customer == null) {
                widget.customers.add(Customer(name: name.text.trim(), phone: phone.text.trim(), address: address.text.trim()));
              } else {
                customer.name = name.text.trim();
                customer.phone = phone.text.trim();
                customer.address = address.text.trim();
              }
              Navigator.pop(ctx, true);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    name.dispose(); phone.dispose(); address.dispose();
    if (result == true && mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final q = search.text.toLowerCase();
    final list = widget.customers.where((c) => c.name.toLowerCase().contains(q) || c.phone.contains(q)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Data Pelanggan')),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Pipo.red, foregroundColor: Colors.white,
        onPressed: () => customerDialog(),
        icon: const Icon(Icons.person_add), label: const Text('Tambah Pelanggan'),
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(14),
          child: TextField(controller: search, onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Cari pelanggan', border: OutlineInputBorder())),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(children: [
            const Expanded(child: Text('Daftar Pelanggan', style: TextStyle(fontWeight: FontWeight.bold))),
            Text('${list.length} pelanggan', style: const TextStyle(color: Pipo.red)),
          ]),
        ),
        Expanded(
          child: list.isEmpty
              ? const EmptyState(icon: Icons.people_outline, title: 'Data tidak ditemukan', subtitle: 'Tambahkan pelanggan baru untuk memulai.')
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: list.length,
                  itemBuilder: (_, i) {
                    final c = list[i];
                    return Card(
                      color: Colors.white,
                      child: ListTile(
                        leading: const CircleAvatar(backgroundColor: Pipo.paleRed, child: Icon(Icons.person, color: Pipo.red)),
                        title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${c.phone}\n${c.address}'),
                        isThreeLine: true,
                        trailing: PopupMenuButton<String>(
                          onSelected: (v) async {
                            if (v == 'edit') {
                              await customerDialog(customer: c);
                            } else {
                              final ok = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(
                                title: const Text('Hapus pelanggan?'),
                                content: Text('Hapus ${c.name}?'),
                                actions: [
                                  TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
                                  TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Hapus')),
                                ],
                              ));
                              if (ok == true) setState(() => widget.customers.remove(c));
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(value: 'edit', child: Text('Edit')),
                            PopupMenuItem(value: 'delete', child: Text('Hapus')),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ]),
    );
  }
}

class ExpensesScreen extends StatefulWidget {
  final List<Expense> expenses;
  const ExpensesScreen({super.key, required this.expenses});
  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  Future<void> addExpense() async {
    final title = TextEditingController();
    final amount = TextEditingController();
    final key = GlobalKey<FormState>();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Pengeluaran'),
        content: Form(key: key, child: Column(mainAxisSize: MainAxisSize.min, children: [
          TextFormField(controller: title, decoration: const InputDecoration(labelText: 'Nama pengeluaran'), validator: (v) => v == null || v.trim().isEmpty ? 'Wajib diisi' : null),
          TextFormField(controller: amount, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Jumlah (Rp)'), validator: (v) => int.tryParse(v ?? '') == null || int.parse(v!) <= 0 ? 'Jumlah tidak valid' : null),
        ])),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          ElevatedButton(onPressed: () {
            if (!key.currentState!.validate()) return;
            widget.expenses.insert(0, Expense(title: title.text.trim(), amount: int.parse(amount.text)));
            Navigator.pop(ctx, true);
          }, child: const Text('Simpan')),
        ],
      ),
    );
    title.dispose(); amount.dispose();
    if (result == true && mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.expenses.fold(0, (s, e) => s + e.amount);
    return Scaffold(
      appBar: AppBar(title: const Text('Pengeluaran')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addExpense, backgroundColor: Pipo.red, foregroundColor: Colors.white,
        icon: const Icon(Icons.add), label: const Text('Tambah Pengeluaran'),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _valueCard('Total Pengeluaran', rupiah(total), Pipo.blue, Icons.payments),
        const SizedBox(height: 18),
        const Text('Riwayat Pengeluaran', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        const SizedBox(height: 10),
        if (widget.expenses.isEmpty) const EmptyState(icon: Icons.receipt_long, title: 'Belum ada pengeluaran', subtitle: 'Catatan pengeluaran akan tampil di sini.'),
        ...widget.expenses.map((e) => Card(color: Colors.white, child: ListTile(
          leading: const CircleAvatar(backgroundColor: Color(0xFFFFF3DD), child: Icon(Icons.receipt, color: Colors.orange)),
          title: Text(e.title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(shortDate(e.date)),
          trailing: Text(rupiah(e.amount), style: const TextStyle(color: Pipo.red, fontWeight: FontWeight.bold)),
        ))),
      ]),
    );
  }
}

class ReportsScreen extends StatelessWidget {
  final List<LaundryOrder> orders;
  final List<Expense> expenses;
  final List<Customer> customers;
  const ReportsScreen({super.key, required this.orders, required this.expenses, required this.customers});
  @override
  Widget build(BuildContext context) {
    final income = orders.where((o) => o.status == 'Selesai').fold(0, (s, o) => s + o.price);
    final expense = expenses.fold(0, (s, e) => s + e.amount);
    return Scaffold(
      appBar: AppBar(title: const Text('Laporan Usaha')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _valueCard('Pendapatan', rupiah(income), Pipo.green, Icons.trending_up),
        _valueCard('Pengeluaran', rupiah(expense), Pipo.yellow, Icons.trending_down),
        _valueCard('Selisih', rupiah(income - expense), Pipo.blue, Icons.account_balance_wallet),
        const SizedBox(height: 10),
        Card(color: Colors.white, child: Padding(padding: const EdgeInsets.all(17), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Statistik Operasional', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 14),
          _stat('Total pelanggan', '${customers.length}'),
          _stat('Total pesanan', '${orders.length}'),
          _stat('Pesanan selesai', '${orders.where((o) => o.status == 'Selesai').length}'),
          _stat('Pesanan berjalan', '${orders.where((o) => o.status != 'Selesai').length}'),
        ]))),
        const Padding(padding: EdgeInsets.only(top: 12), child: Text('Laporan dihitung dari data selama aplikasi berjalan.', style: TextStyle(color: Pipo.muted, fontSize: 11))),
      ]),
    );
  }
}

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Layanan Laundry')),
    body: ListView(padding: const EdgeInsets.all(14), children: const [
      _ServiceTile(icon: Icons.local_laundry_service, title: 'Cuci Kering', price: 'Rp 7.000 / Kg'),
      _ServiceTile(icon: Icons.checkroom, title: 'Cuci + Setrika', price: 'Rp 10.000 / Kg'),
      _ServiceTile(icon: Icons.bolt, title: 'Laundry Express', price: 'Rp 15.000 / Kg'),
      _ServiceTile(icon: Icons.checkroom, title: 'Setrika Saja', price: 'Rp 6.000 / Kg'),
    ]),
  );
}

class _ServiceTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String price;
  const _ServiceTile({required this.icon, required this.title, required this.price});
  @override
  Widget build(BuildContext context) => Card(color: Colors.white, child: ListTile(
    leading: CircleAvatar(backgroundColor: Pipo.paleRed, child: Icon(icon, color: Pipo.red)),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
    subtitle: Text(price),
  ));
}

class EmployeesScreen extends StatelessWidget {
  const EmployeesScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Data Karyawan')),
    body: ListView(padding: const EdgeInsets.all(14), children: const [
      _EmployeeTile(name: 'Rizky Pratama', role: 'Kasir'),
      _EmployeeTile(name: 'Dina Amelia', role: 'Operator Laundry'),
      _EmployeeTile(name: 'Fajar Ramadhan', role: 'Staff Laundry'),
      Padding(padding: EdgeInsets.all(12), child: Text('Data karyawan pada halaman ini merupakan data contoh.', style: TextStyle(color: Pipo.muted, fontSize: 11))),
    ]),
  );
}

class _EmployeeTile extends StatelessWidget {
  final String name;
  final String role;
  const _EmployeeTile({required this.name, required this.role});
  @override
  Widget build(BuildContext context) => Card(color: Colors.white, child: ListTile(
    leading: const CircleAvatar(backgroundColor: Color(0xFFE8F5E9), child: Icon(Icons.person, color: Pipo.green)),
    title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
    subtitle: Text(role),
    trailing: const Icon(Icons.verified_outlined, color: Pipo.green),
  ));
}

class AllFeaturesScreen extends StatelessWidget {
  final List<Customer> customers;
  final List<LaundryOrder> orders;
  final List<Expense> expenses;
  const AllFeaturesScreen({super.key, required this.customers, required this.orders, required this.expenses});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Semua Fitur')),
    body: ListView(padding: const EdgeInsets.all(14), children: [
      ListTile(leading: const Icon(Icons.people, color: Pipo.red), title: const Text('Pelanggan'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CustomersScreen(customers: customers)))),
      ListTile(leading: const Icon(Icons.payments, color: Pipo.red), title: const Text('Pengeluaran'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ExpensesScreen(expenses: expenses)))),
      ListTile(leading: const Icon(Icons.analytics, color: Pipo.red), title: const Text('Laporan Usaha'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReportsScreen(orders: orders, expenses: expenses, customers: customers)))),
      ListTile(leading: const Icon(Icons.local_offer, color: Pipo.red), title: const Text('Layanan'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ServicesScreen()))),
      ListTile(leading: const Icon(Icons.groups, color: Pipo.red), title: const Text('Karyawan'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EmployeesScreen()))),
    ]),
  );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Profil Saya')),
    body: ListView(padding: const EdgeInsets.all(18), children: const [
      CircleAvatar(radius: 42, backgroundColor: Pipo.paleRed, child: Icon(Icons.person, size: 48, color: Pipo.red)),
      SizedBox(height: 14),
      Text('Mario Wickacsono', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      Text('Owner • Mewing Laundry', textAlign: TextAlign.center, style: TextStyle(color: Pipo.muted)),
      SizedBox(height: 24),
      ListTile(leading: Icon(Icons.email_outlined), title: Text('Email'), subtitle: Text('owner@piposmart.id')),
      ListTile(leading: Icon(Icons.phone_outlined), title: Text('Nomor Telepon'), subtitle: Text('Belum diatur')),
    ]),
  );
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Tentang Piposmart')),
    body: const Center(child: Padding(
      padding: EdgeInsets.all(25),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.local_laundry_service, color: Pipo.red, size: 65),
        SizedBox(height: 12),
        Text('PIPOSMART', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: Pipo.red)),
        SizedBox(height: 8),
        Text('Aplikasi manajemen laundry untuk membantu pengelolaan transaksi, pelanggan, dan operasional outlet.', textAlign: TextAlign.center, style: TextStyle(color: Pipo.muted)),
        SizedBox(height: 12),
        Text('Versi 1.0.0', style: TextStyle(fontWeight: FontWeight.bold)),
      ]),
    )),
  );
}

Widget _valueCard(String title, String value, Color color, IconData icon) => Container(
  margin: const EdgeInsets.only(bottom: 11),
  padding: const EdgeInsets.all(17),
  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
  child: Row(children: [
    CircleAvatar(backgroundColor: color.withValues(alpha: .16), child: Icon(icon, color: color)),
    const SizedBox(width: 12),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(color: Pipo.muted, fontSize: 12)),
      const SizedBox(height: 4),
      Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 19)),
    ])),
  ]),
);

Widget _stat(String label, String value) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 7),
  child: Row(children: [
    Expanded(child: Text(label, style: const TextStyle(color: Pipo.muted))),
    Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
  ]),
);

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const EmptyState({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 54, color: Colors.black26),
        const SizedBox(height: 12),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 5),
        Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Pipo.muted, fontSize: 12)),
      ]),
    ),
  );
}
