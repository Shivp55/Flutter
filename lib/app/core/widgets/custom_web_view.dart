// import 'package:webview_flutter/webview_flutter.dart';
//
// import '../../../export.dart';
// import '../../service_provider_app/bankAccount/model/bank_account_provider.dart';
//
// class CustomWebViewWidget extends StatefulWidget {
//   final String launchUrl;
//   final String
//
//   const CustomWebViewWidget({Key? key, required this.launchUrl,})
//       : super(key: key);
//
//   @override
//   State<CustomWebViewWidget> createState() => _CustomWebViewWidgetState();
// }
//
// class _CustomWebViewWidgetState extends State<CustomWebViewWidget> {
//   late final WebViewController _controller;
//   bool _loading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(NavigationDelegate(
//         onPageFinished: (String url) {
//           if (url.contains("redirect?scope")) {
//           //  if (url.contains("write&code")) {
//             hitBankDetailsApi(url: url);
//           } else if (url.contains("failure")) {}
//         },
//         onWebResourceError: (WebResourceError error) {
//           print("Web resource error: ${error.description}");
//         },
//       ))
//       ..loadRequest(Uri.parse(widget.launchUrl));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         appBarTitleText: widget.app,
//         centerTitle: true,
//         titleTextColor: Colors.black,
//         backButtonColor: Colors.black,
//         onTap: () {
//           Get.back();
//         },
//       ),
//       body: WebViewWidget(controller: _controller),
//     );
//   }
//
//   hitBankDetailsApi({url}) async {
//     customLoader.show(context);
//     var request = {'url': url};
//     try {
//       final response = DioClient().post(
//         "/api/transaction/create-connect-account",
//         data: FormData.fromMap(request),
//         skipAuth: false,
//       );
//
//       BankAccountDetailsProvider bankAccountDetailsProvider = BankAccountDetailsProvider.fromJson(await response);
//       customLoader.hide();
//       Get.offAllNamed(AppRoutes.mainScreenProvider);
//       showInSnackBar(message: bankAccountDetailsProvider.message.toString());
//     } catch (e, str) {
//       customLoader.hide();
//       Future.error(NetworkExceptions.getDioException(
//           e, str, "/api/transaction/create-connect-account"));
//       showInSnackBar(message: NetworkExceptions.messageData);
//     }
//   }
// }
//
// //body: Stack(children: [
// //         WebViewWidget(controllers: _controller),
// //         if (_loading) const Center(child: CircularProgressIndicator(color: colorAppColors,))
// //       ]),
