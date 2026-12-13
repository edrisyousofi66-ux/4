import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final amount = TextEditingController(text: '1');
  final rate = TextEditingController();

  @override
  void dispose() {
    amount.dispose();
    rate.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تبدیل ارز')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _Notice(
            'برای جلوگیری از نمایش نرخ ساختگی، نرخ تبدیل تا زمان اتصال منبع معتبر باید توسط کاربر وارد شود.',
          ),
          const SizedBox(height: 16),
          TextField(
            controller: amount,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'مقدار مبدا',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: rate,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'نرخ هر واحد (ورودی دستی)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              final a = double.tryParse(amount.text);
              final r = double.tryParse(rate.text);

              if (a == null || r == null || a < 0 || r <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('مقدار و نرخ معتبر وارد کنید.'),
                  ),
                );
                return;
              }

              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('نتیجه محاسبه'),
                  content: Text((a * r).toStringAsFixed(4)),
                  actions: [
                    TextButton(
                      onPressed: () => context.pop(),
                      child: const Text('بستن'),
                    ),
                  ],
                ),
              );
            },
            child: const Text('محاسبه'),
          ),
        ],
      ),
    );
  }
}

class GoldPage extends StatelessWidget {
  const GoldPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('نرخ طلا')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _Notice(
            'نرخ زنده طلا هنوز به منبع دارای مجوز متصل نیست. هیچ قیمت تخمینی یا ساختگی نمایش داده نمی‌شود.',
          ),
          const SizedBox(height: 12),
          for (final k in [
            '۱۸ عیار',
            '۲۱ عیار',
            '۲۲ عیار',
            '۲۴ عیار',
            'اونس جهانی',
            'مثقال',
          ])
            Card(
              child: ListTile(
                leading: const Icon(Icons.workspace_premium),
                title: Text(k),
                subtitle: const Text('ناموجود — منبع نرخ متصل نشده'),
              ),
            ),
        ],
      ),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final a = TextEditingController();
  final b = TextEditingController();

  String result = '';

  @override
  void dispose() {
    a.dispose();
    b.dispose();
    super.dispose();
  }

  Widget _calc(String title, VoidCallback action) {
    return OutlinedButton(
      onPressed: action,
      child: Text(title),
    );
  }

  void _do(double Function(double, double) operation) {
    final x = double.tryParse(a.text);
    final y = double.tryParse(b.text);

    if (x == null || y == null) {
      setState(() => result = 'مقادیر معتبر وارد کنید');
      return;
    }

    final value = operation(x, y);

    setState(() {
      result = value.isFinite
          ? value.toStringAsFixed(4)
          : 'عملیات نامعتبر';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ماشین‌حساب مالی'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: a,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'مبلغ اول',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: b,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'مبلغ دوم / درصد',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _calc('جمع', () => _do((x, y) => x + y)),
              _calc('تفریق', () => _do((x, y) => x - y)),
              _calc('ضرب', () => _do((x, y) => x * y)),
              _calc('تقسیم', () => _do(
                    (x, y) => y == 0 ? double.nan : x / y,
                  )),
              _calc('درصد مبلغ اول', () => _do((x, y) => x * y / 100)),
            ],
          ),
          const SizedBox(height: 20),
          SelectableText(
            result,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ],
      ),
    );
  }
}

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  final c = TextEditingController();
  final p = TextEditingController();

  bool above = true;
  final items = <String>[];

  @override
  void dispose() {
    c.dispose();
    p.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('هشدار قیمت')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _Notice(
            'این نسخه هشدارها را فقط روی همین دستگاه نگه می‌دارد. برای هشدار پس‌زمینه و چنددستگاهی، ورود کاربر و سرویس اعلان سمت سرور لازم است.',
          ),
          const SizedBox(height: 12),
          TextField(
            controller: c,
            decoration: const InputDecoration(
              labelText: 'نماد ارز یا دارایی',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: p,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'قیمت هدف',
              border: OutlineInputBorder(),
            ),
          ),
          SwitchListTile(
            value: above,
            onChanged: (v) => setState(() => above = v),
            title: Text(
              above ? 'هشدار هنگام رسیدن به بالاتر' : 'هشدار هنگام رسیدن به پایین‌تر',
            ),
          ),
          FilledButton(
            onPressed: () {
              final price = double.tryParse(p.text);

              if (c.text.trim().isEmpty || price == null || price <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('نماد و قیمت معتبر وارد کنید.'),
                  ),
                );
                return;
              }

              setState(() {
                items.add(
                  '${c.text} — ${above ? 'بالاتر از' : 'پایین‌تر از'} ${p.text}',
                );
              });

              c.clear();
              p.clear();
            },
            child: const Text('ذخیره هشدار'),
          ),
          for (final i in items)
            ListTile(
              leading: const Icon(Icons.notifications_active_outlined),
              title: Text(i),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => setState(() => items.remove(i)),
              ),
            ),
        ],
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text),
    );
  }
}
