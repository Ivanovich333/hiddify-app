import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF0A0E1A))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) {
            if (mounted) setState(() => _isLoading = true);
          },
          onPageFinished: (_) {
            if (mounted) setState(() => _isLoading = false);
            // Inject JS bridge for purchase callbacks
            _controller.runJavaScript('''
              window.WhiteStop = {
                onPurchase: function(userId) {
                  WhiteStop.postMessage(JSON.stringify({
                    type: 'purchase',
                    userId: userId
                  }));
                }
              };
            ''');
          },
          onWebResourceError: (error) {
            if (mounted) setState(() => _isLoading = false);
          },
        ),
      )
      ..addJavaScriptChannel(
        'WhiteStop',
        onMessageReceived: (message) {
          // Handle purchase callback from miniapp
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Подписка оформлена! Перейдите на Главную для подключения.'),
              backgroundColor: Color(0xFF00D9A6),
            ),
          );
        },
      )
      ..loadRequest(Uri.parse('https://white-stop.com/miniapp/'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: Stack(
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading)
              const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF00D9A6),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
