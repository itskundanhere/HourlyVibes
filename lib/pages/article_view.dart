import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ArticleView extends StatefulWidget {
  final String blogUrl; // Use `final` for immutability
  ArticleView({required this.blogUrl});

  @override
  State<ArticleView> createState() => _ArticleViewState();
}

class _ArticleViewState extends State<ArticleView> {
  late final WebViewController _controller; // Declare WebViewController
  final ValueNotifier<bool> _isLoading = ValueNotifier(true); // Manage loading state

  @override
  void initState() {
    super.initState();
    // Initialize the WebViewController
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            _isLoading.value = true; // Show loader when page starts loading
          },
          onPageFinished: (url) {
            Future.delayed(const Duration(milliseconds: 300), () {
              _isLoading.value = false; // Hide loader when page finishes loading
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.blogUrl));
  }

  @override
  Widget build(BuildContext context) {
    if (widget.blogUrl.isEmpty || !Uri.tryParse(widget.blogUrl)!.hasAbsolutePath) {
      return const Center(child: Text("Invalid URL"));
    }
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Article",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              "View",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          ValueListenableBuilder<bool>(
            valueListenable: _isLoading,
            builder: (context, isLoading, child) {
              return isLoading
                  ? Container(
                      color: Colors.white.withOpacity(0.8),
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    )
                  : const SizedBox.shrink(); // Hide the loader when not loading
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _isLoading.dispose(); // Dispose ValueNotifier to free resources
    super.dispose();
  }
}
