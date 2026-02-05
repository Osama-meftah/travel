import 'package:flutter/material.dart';

class PaymentData extends StatelessWidget {
  const PaymentData({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'بيانات الدفع',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              const Text('الحساب البنكي السعودي:'),
              const Text('SA5005000068203602282000 - مصرف الإنماء'),
              const SizedBox(height: 10),
              const Text('الحساب البنكي اليمني :'),
              const Text('3025931016 / 3013280327 - الكريمي'),
            ],
          ),
        ),
      ),
    );
  }
}
