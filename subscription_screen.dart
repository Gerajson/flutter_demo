import 'package:flutter/material.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  bool _isSubscribed = false;
  bool _loading = false;

  Future<void> _processPayment() async {
    setState(() => _loading = true);
    // Имитация запроса к REST API платежного шлюза
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isSubscribed = true;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Подписка и платежи')),
      body: Center(
        child: _isSubscribed
            ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle, color: Colors.green, size: 80),
                  SizedBox(height: 20),
                  Text('Вы подписаны!', style: TextStyle(fontSize: 24)),
                ],
              )
            : Card(
                margin: const EdgeInsets.all(20),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Премиум подписка',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      const Text('Доступ ко всем функциям без ограничений'),
                      const SizedBox(height: 20),
                      _loading
                          ? const CircularProgressIndicator()
                          : ElevatedButton(
                              onPressed: _processPayment,
                              child: const Text('Купить за 99 руб.'),
                            ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
