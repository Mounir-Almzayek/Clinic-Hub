import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:project1/data/repositories/auth_local_repository.dart';
import '../../widget/custom_app_bar.dart';
import 'package:project1/generated/l10n.dart';

class ElevenLabsWebView extends StatefulWidget {
  @override
  _ElevenLabsWebViewState createState() => _ElevenLabsWebViewState();
}

class _ElevenLabsWebViewState extends State<ElevenLabsWebView> {
  InAppWebViewController? webViewController;

  @override
  Widget build(BuildContext context) {
    final userName = "Mounir";
    return Scaffold(
      appBar: CustomAppBar(
        title: S.of(context).aiVoiceChat,
      ),
      body: InAppWebView(
        initialUrlRequest: URLRequest(
          url: WebUri(
              'file:///android_asset/flutter_assets/assets/elevenlabs_widget.html'
              '?user_name=$userName&secret_user_token=Bearer ${AuthLocalRepository.retrieveToken()}'),
        ),
        initialOptions: InAppWebViewGroupOptions(
          android: AndroidInAppWebViewOptions(
            useHybridComposition: true,
          ),
          ios: IOSInAppWebViewOptions(
            allowsInlineMediaPlayback: true,
          ),
        ),
        onWebViewCreated: (controller) {
          webViewController = controller;
        },
        androidOnPermissionRequest: (controller, origin, resources) async {
          return PermissionRequestResponse(
            resources: resources,
            action: PermissionRequestResponseAction.GRANT,
          );
        },
        onLoadStop: (controller, url) async {
          await controller.evaluateJavascript(source: """
            document.body.style.zoom = '3';
          """);
        },
      ),
    );
  }
}
