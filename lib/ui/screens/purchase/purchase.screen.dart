import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wardrobe_flutter/core/events/purchase.event.dart';
import 'package:wardrobe_flutter/main.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

@RoutePage()
class PurchaseScreen extends StatefulWidget {
  final String purchaseUrl;

  const PurchaseScreen({super.key, required this.purchaseUrl});

  @override
  State<PurchaseScreen> createState() => _PurchaseScreenState();
}

class _PurchaseScreenState extends State<PurchaseScreen> {
  late final WebViewController _controller;

  final String successUrl = 'https://warobe.org/stripe/payment/success';
  final String failureUrl = 'https://warobe.org/stripe/payment/failed';

  @override
  void initState() {
    super.initState();

    late final PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    final WebViewController controller =
        WebViewController.fromPlatformCreationParams(params);

    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            final url = request.url;
            if (url.startsWith(successUrl) || url.startsWith(failureUrl)) {
              // Finish view after 2 seconds
              Timer(const Duration(seconds: 2), () {
                if (mounted) AutoRouter.of(context).pop();
              });

              // Optionally refresh user data here
              if (url.startsWith(successUrl)) {
                _refreshUserData(true);
              } else if (url.startsWith(failureUrl)) {
                _refreshUserData(false);
              }
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.purchaseUrl));

    if (controller.platform is AndroidWebViewController) {
      AndroidWebViewController.enableDebugging(true);
      (controller.platform as AndroidWebViewController)
          .setMediaPlaybackRequiresUserGesture(false);
    }

    _controller = controller;
  }

  void _refreshUserData(bool result) {
    wardrobeEventBus.fire(PurchaseEvent(refresh: result));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: PopScope(
        canPop: true,
        child: Stack(
          children: [
            WebViewWidget(controller: _controller),
            Visibility(
              visible: false,
              child: Positioned(
                top: 40,
                left: 16,
                child: GestureDetector(
                  onTap: () => AutoRouter.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
