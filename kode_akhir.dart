import 'package:flutter/material.dart';

void main() => runApp(const PiposmartApp());

class PiposmartApp extends StatelessWidget {
  const PiposmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AyoCuci',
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
  static const red = Color(0xFFF45B3C);
  static const deepRed = Color(0xFFF9822B);
  static const paleRed = Color(0xFFFFF0EB);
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
                      const Image(image: AssetImage('assets/icons/logo/logo_login_screen.webp'), height: 56),
                      const SizedBox(height: 8),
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
                      const Text('Powered by AyoCuci', textAlign: TextAlign.center,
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
    void refresh() => setState(() {});
    final pages = [
      RefHome(customers: customers, orders: orders, expenses: expenses,
        revenue: revenue, totalExpense: totalExpense,
        onNavigate: (i) => setState(() => tab = i),
        onOpen: (page) => Navigator.push(context, MaterialPageRoute(builder: (_) => page)).then((_) => refresh())),
      RefTransactions(orders: orders, customers: customers, onChanged: refresh),
      const ScanTab(),
      RefStatus(orders: orders, onDetail: () => setState(() => tab = 1)),
      RefAccount(onLogout: () => Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false)),
    ];
    NavigationDestination item(String file, String label) {
      final image = AssetImage('assets/icons/home/$file.webp');
      return NavigationDestination(
          icon: ImageIcon(image, color: Pipo.muted),
          selectedIcon: ImageIcon(image, color: Pipo.red), label: label);
    }

    return Scaffold(
      backgroundColor: Pipo.red,
      body: SafeArea(bottom: false, child: ColoredBox(color: Pipo.bg,
          child: IndexedStack(index: tab, children: pages))),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        backgroundColor: Colors.white,
        indicatorColor: Colors.transparent,
        destinations: [
          item('Home', 'Beranda'),
          item('Ringkasan', 'Transaksi'),
          const NavigationDestination(label: 'Scan', icon: CircleAvatar(
              radius: 22, backgroundColor: Pipo.red,
              child: Icon(Icons.qr_code_scanner, color: Colors.white))),
          item('Status', 'Status'),
          item('Profile', 'Akun'),
        ],
      ),
    );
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
      Text('Piposmart', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      Text('Owner • Piposmart Digital', textAlign: TextAlign.center, style: TextStyle(color: Pipo.muted)),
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
    appBar: AppBar(title: const Text('Tentang AyoCuci')),
    body: const Center(child: Padding(
      padding: EdgeInsets.all(25),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Image(image: AssetImage('assets/icons/logo/logo_final.webp'), height: 90),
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
        Image.asset('assets/no-data/${title.contains('pengeluaran') ? 'no data menu pengeluaran' : title.contains('pesanan') ? 'no_data_status' : title.contains('transaksi') ? 'no data ringkasan' : 'no data menu pelanggan'}.webp', height: 120),
        const SizedBox(height: 12),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 5),
        Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Pipo.muted, fontSize: 12)),
      ]),
    ),
  );
}

// ================= Tampilan utama =================
BoxDecoration _box([Color c = Colors.white, double r = 12]) => BoxDecoration(
    color: c,
    borderRadius: BorderRadius.circular(r),
    boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 6, offset: Offset(0, 2))]);

Widget _t(String s, {double size = 12, Color color = Pipo.ink, bool bold = false}) => Text(s,
    style: TextStyle(fontSize: size, color: color, fontWeight: bold ? FontWeight.bold : FontWeight.normal));

Widget _header(String title, [Widget? action]) => Container(
    height: 56,
    color: Pipo.red,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(children: [
      Expanded(child: _t(title, size: 19, color: Colors.white)),
      if (action != null) action,
    ]));

// ---------- Beranda ----------
class RefHome extends StatefulWidget {
  final List<Customer> customers;
  final List<LaundryOrder> orders;
  final List<Expense> expenses;
  final int revenue, totalExpense;
  final ValueChanged<int> onNavigate;
  final ValueChanged<Widget> onOpen;
  const RefHome({super.key, required this.customers, required this.orders, required this.expenses,
      required this.revenue, required this.totalExpense, required this.onNavigate, required this.onOpen});
  @override
  State<RefHome> createState() => _RefHomeState();
}

class _RefHomeState extends State<RefHome> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final sales = widget.orders.fold(0, (s, o) => s + o.price);
    final data = [
      [('Pendapatan Bersih', '${widget.revenue - widget.totalExpense}'), ('Penjualan', '$sales'),
        ('Pengeluaran', '${widget.totalExpense}'), ('Pendapatan Kotor', '${widget.revenue}')],
      [('Total Pesanan', '${widget.orders.length}'), ('Selesai', '${widget.orders.where((o) => o.status == 'Selesai').length}'),
        ('Berjalan', '${widget.orders.where((o) => o.status != 'Selesai').length}'), ('Pelanggan', '${widget.customers.length}')],
      [('Outlet', '1'), ('Karyawan', '3'), ('Layanan', '4'), ('Pelanggan', '${widget.customers.length}')],
    ][tab];
    const colors = [Color(0xFFE3F3E1), Color(0xFFFFF3D6), Color(0xFFDDF0FC), Color(0xFFFFE1E7)];
    final menu = <(String, String?, VoidCallback)>[
      ('Pesanan', 'ic_baju', () => widget.onNavigate(1)),
      ('Layanan', 'layanan', () => widget.onOpen(const ServicesScreen())),
      ('Pelanggan', 'home/pelanggan_new', () => widget.onOpen(CustomersScreen(customers: widget.customers))),
      ('Karyawan', 'home/karyawan_new', () => widget.onOpen(const EmployeesScreen())),
      ('Tambah\nOutlet', 'outlet', () => toast(context, 'Fitur outlet belum tersedia.')),
      ('Pengeluaran', 'pengeluaran', () => widget.onOpen(ExpensesScreen(expenses: widget.expenses))),
      ('Laporan\nUsaha', 'laporan', () => widget.onOpen(ReportsScreen(orders: widget.orders, expenses: widget.expenses, customers: widget.customers))),
      ('Lihat\nSemua', null, () => widget.onOpen(AllFeaturesScreen(customers: widget.customers, orders: widget.orders, expenses: widget.expenses))),
    ];

    Widget action(IconData i, String l) => InkWell(
        onTap: () => toast(context, '$l belum tersedia.'),
        child: Padding(
            padding: const EdgeInsets.only(left: 18),
            child: Column(children: [Icon(i, color: Colors.white), _t(l, size: 11, color: Colors.white)])));

    return ListView(padding: EdgeInsets.zero, children: [
      Container(
        color: Pipo.red,
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
        child: Column(children: [
          const Align(alignment: Alignment.centerLeft, child: Image(image: AssetImage('assets/icons/ic_logo_home.webp'), height: 26)),
          const SizedBox(height: 12),
          Row(children: [
            const CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.person, color: Pipo.muted)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _t('Piposmart', size: 15, color: Colors.white, bold: true),
              _t('Owner', color: Colors.white70),
            ])),
            const Icon(Icons.notifications_active_outlined, color: Colors.white, size: 28),
          ]),
          const SizedBox(height: 18),
          Row(children: [
            Expanded(child: _t('Hai, Mewing Laundry\nSemangat tingkatkan omset', color: Colors.white)),
            action(Icons.history, 'History'),
            action(Icons.account_balance_wallet, 'Top Up'),
          ]),
        ]),
      ),
      Container(
        color: Pipo.red,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          decoration: _box(Colors.white, 24),
          child: Row(children: [
            for (final (i, l) in ['Keuangan', 'Ringkasan', 'Outlet'].indexed)
              Expanded(child: GestureDetector(
                onTap: () => setState(() => tab = i),
                child: Container(
                  padding: const EdgeInsets.all(13),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: tab == i ? Pipo.paleRed : null, borderRadius: BorderRadius.circular(24)),
                  child: _t(l, size: 13, color: tab == i ? Pipo.red : Pipo.ink),
                ),
              )),
          ]),
        ),
      ),
      Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.all(12),
        decoration: _box(),
        child: GridView.count(
          crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 2.1,
          children: [
            for (final (i, d) in data.indexed)
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: colors[i], borderRadius: BorderRadius.circular(10)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center,
                    children: [_t(d.$1, size: 11, color: Pipo.muted), _t(d.$2, size: 17)]),
              ),
          ],
        ),
      ),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 12),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: _box(),
        child: GridView.count(
          crossAxisCount: 4, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), childAspectRatio: .8,
          children: [
            for (final (label, asset, tap) in menu)
              InkWell(onTap: tap, child: Column(children: [
                SizedBox(height: 48, child: asset == null
                    ? const Icon(Icons.apps, size: 36)
                    : Image.asset('assets/icons/$asset.webp')),
                const SizedBox(height: 6),
                Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11)),
              ])),
          ],
        ),
      ),
      Align(
        alignment: Alignment.centerRight,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: OutlinedButton.icon(
              onPressed: () => toast(context, 'Belum ada promo.'),
              icon: const Icon(Icons.card_giftcard),
              label: const Text('Lihat Promo')),
        ),
      ),
    ]);
  }
}

// ---------- Transaksi ----------
class RefTransactions extends StatefulWidget {
  final List<LaundryOrder> orders;
  final List<Customer> customers;
  final VoidCallback onChanged;
  const RefTransactions({super.key, required this.orders, required this.customers, required this.onChanged});
  @override
  State<RefTransactions> createState() => _RefTransactionsState();
}

class _RefTransactionsState extends State<RefTransactions> {
  static const statuses = {'Semua': Pipo.ink, 'Diterima': Pipo.purple, 'Diproses': Pipo.blue,
      'Siap diambil': Pipo.yellow, 'Selesai': Pipo.green};
  String filter = 'Semua', query = '';
  bool searching = false, newest = true;

  Future<void> add() async {
    if (widget.customers.isEmpty) return toast(context, 'Tambahkan pelanggan terlebih dahulu.');
    final o = await Navigator.push<LaundryOrder>(context, MaterialPageRoute(
        builder: (_) => AddOrderScreen(customers: widget.customers, number: widget.orders.length + 1)));
    if (o == null) return;
    widget.orders.add(o);
    widget.onChanged();
  }

  Future<void> detail(LaundryOrder o) async {
    final s = await showModalBottomSheet<String>(context: context, builder: (ctx) => SafeArea(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ListTile(title: Text('${o.id} • ${o.customer.name}'), subtitle: Text('${o.service}, ${o.weight} Kg')),
        for (final s in statuses.keys.skip(1))
          ListTile(title: Text(s), trailing: s == o.status ? const Icon(Icons.check) : null,
              onTap: () => Navigator.pop(ctx, s)),
      ]),
    ));
    if (s == null) return;
    o.status = s;
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final list = widget.orders.where((o) =>
        (filter == 'Semua' || o.status == filter) &&
        '${o.id} ${o.customer.name}'.toLowerCase().contains(query.toLowerCase())).toList()
      ..sort((a, b) => newest ? b.date.compareTo(a.date) : a.date.compareTo(b.date));

    return Scaffold(
      floatingActionButton: FloatingActionButton(
          backgroundColor: Pipo.red, foregroundColor: Colors.white, onPressed: add, child: const Icon(Icons.add)),
      body: Column(children: [
        _header('Transaksi Outlet', IconButton(
            onPressed: () => setState(() { searching = !searching; query = ''; }),
            icon: const Icon(Icons.search, color: Colors.white))),
        if (searching)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: TextField(autofocus: true, onChanged: (v) => setState(() => query = v),
                decoration: const InputDecoration(hintText: 'Cari transaksi', isDense: true, border: OutlineInputBorder())),
          ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(children: [
            OutlinedButton.icon(onPressed: () => setState(() => newest = !newest),
                icon: const Icon(Icons.calendar_today, size: 16), label: Text(newest ? 'Terbaru' : 'Terlama')),
          ]),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
          child: Row(children: [
            for (final e in statuses.entries)
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Badge(
                  label: Text('${widget.orders.where((o) => e.key == 'Semua' || o.status == e.key).length}'),
                  child: ChoiceChip(
                    label: _t(e.key, color: filter == e.key ? Colors.white : e.value),
                    selected: filter == e.key,
                    showCheckmark: false,
                    selectedColor: e.value,
                    side: BorderSide(color: e.value),
                    onSelected: (_) => setState(() => filter = e.key),
                  ),
                ),
              ),
          ]),
        ),
        Expanded(
          child: list.isEmpty
              ? const EmptyState(icon: Icons.receipt_long, title: 'Belum ada transaksi', subtitle: 'Tekan + untuk menambahkan.')
              : ListView(padding: const EdgeInsets.fromLTRB(12, 4, 12, 80), children: [
                  for (final o in list)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: _box(),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                          _t(o.id, color: Pipo.red),
                          _t(o.status == 'Selesai' ? 'Lunas' : 'Belum Lunas',
                              color: o.status == 'Selesai' ? Pipo.green : Pipo.red, bold: true),
                        ]),
                        const SizedBox(height: 6),
                        Row(children: [
                          Expanded(child: _t(o.customer.name, size: 14, bold: true)),
                          _t(shortDate(o.date), size: 11),
                        ]),
                        const SizedBox(height: 8),
                        Row(children: [
                          Expanded(child: _t(o.status, color: statuses[o.status]!, bold: true)),
                          _t(rupiah(o.price), size: 14, color: Pipo.red, bold: true),
                        ]),
                        const Divider(),
                        Row(children: [
                          Expanded(child: _t('Estimasi diambil\n${shortDate(o.date.add(const Duration(days: 1)))}\n1 layanan', size: 11)),
                          OutlinedButton(onPressed: () => detail(o), child: const Text('Lihat Detail')),
                        ]),
                      ]),
                    ),
                ]),
        ),
      ]),
    );
  }
}

// ---------- Status ----------
class RefStatus extends StatelessWidget {
  final List<LaundryOrder> orders;
  final VoidCallback onDetail;
  const RefStatus({super.key, required this.orders, required this.onDetail});

  @override
  Widget build(BuildContext context) {
    final open = orders.where((o) => o.status != 'Selesai');
    final late = open.where((o) => DateTime.now().difference(o.date).inDays > 2).length;
    Widget banner(String title, int n, Color c, IconData icon) => Container(
          height: 130,
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: _box(c, 16),
          child: Row(children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _t(title, size: 13, color: Colors.white, bold: true),
              const SizedBox(height: 10),
              Container(
                  width: 56, height: 56, alignment: Alignment.center,
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                  child: _t('$n', size: 22, color: Colors.white)),
            ]),
            const Spacer(),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Expanded(child: Icon(icon, size: 60, color: Colors.white70)),
              ActionChip(label: const Text('Lihat Detail  ›'), backgroundColor: Colors.white, onPressed: onDetail),
            ]),
          ]),
        );
    return Column(children: [
      _header('Status Orderan'),
      Expanded(child: ListView(padding: const EdgeInsets.all(18), children: [
        _t('Hai, Mewing Laundry\nIni pesanan yang harus kamu selesaikan', size: 13, color: Pipo.muted),
        const SizedBox(height: 16),
        banner('Selesai', orders.length - open.length, Pipo.purple, Icons.local_laundry_service),
        banner('Terlambat', late, Pipo.red, Icons.inventory_2),
        banner('Harus Selesai', open.length, const Color(0xFFF0C75E), Icons.iron),
      ])),
    ]);
  }
}

// ---------- Akun ----------
class RefAccount extends StatelessWidget {
  final VoidCallback onLogout;
  const RefAccount({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    void open(Widget page) => Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    void soon() => toast(context, 'Fitur belum tersedia.');
    final items = <(IconData, Color, String, VoidCallback)>[
      (Icons.person_outline, Pipo.blue, 'Profil Saya', () => open(const ProfileScreen())),
      (Icons.print_outlined, Pipo.green, 'Printer & Nota', soon),
      (Icons.lock_open, Colors.orange, 'Ganti Password', soon),
      (Icons.qr_code, Pipo.purple, 'Berikan Ulasan PlayStore', soon),
      (Icons.description_outlined, Pipo.green, 'Syarat dan Ketentuan', soon),
      (Icons.shield_outlined, Colors.pink, 'Kebijakan Privasi', soon),
      (Icons.info_outline, Colors.orange, 'Tentang Kami', () => open(const AboutScreen())),
      (Icons.redo, Pipo.blue, 'Bagikan Aplikasi', soon),
    ];
    return Column(children: [
      Container(
        width: double.infinity, color: Pipo.red, padding: const EdgeInsets.fromLTRB(70, 16, 20, 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _t('Piposmart  •  Owner', size: 15, color: Colors.white, bold: true),
          _t('Mewing Laundry', color: Colors.white),
          const SizedBox(height: 10),
          Wrap(spacing: 8, children: const [
            Chip(avatar: Icon(Icons.history), label: Text('Membership 0 Hari')),
            Chip(label: Text('NO PACKAGE YET')),
          ]),
        ]),
      ),
      Expanded(child: ListView(padding: const EdgeInsets.all(14), children: [
        for (final (icon, color, title, tap) in items)
          Card(color: Colors.white, margin: const EdgeInsets.only(bottom: 6), child: ListTile(
              dense: true, leading: Icon(icon, color: color), title: Text(title),
              trailing: const Icon(Icons.chevron_right), onTap: tap)),
      ])),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          _t('AyoCuci 6.0.2', color: Pipo.muted), _t('#pakeAYOCUCIaja'),
        ]),
      ),
      Padding(
        padding: const EdgeInsets.all(12),
        child: FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: Pipo.red, minimumSize: const Size.fromHeight(44)),
            onPressed: onLogout, icon: const Icon(Icons.logout), label: const Text('KELUAR')),
      ),
    ]);
  }
}