import 'package:flutter_stripe/flutter_stripe.dart';

import '../../../../export.dart';
import 'package:http/http.dart' as http;

class AddCardDetailController extends GetxController {
  final GlobalKey<FormState> formGlobalKey = GlobalKey<FormState>();
  ErrorMessageResponseModel errorMessageResponseModel =
      ErrorMessageResponseModel();

  TextEditingController cardHolderNameController = TextEditingController();
  TextEditingController cardNumberController = TextEditingController();
  TextEditingController cardExpiryController = TextEditingController();
  TextEditingController cardCvvController = TextEditingController();
  RxBool isSelect = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  var isAddLoad = false;

  createToken() async {
    customLoader.show(Get.context);
    try {
      await Stripe.instance.dangerouslyUpdateCardDetails(CardDetails(
        number: cardNumberController.text,
        cvc: cardCvvController.text,
        expirationMonth:
            int.parse(cardExpiryController.text.split("/").first.trim()),
        expirationYear:
            int.parse(cardExpiryController.text.split("/").last.trim()),
      ));
    } catch (e) {
      debugPrint("eeeeeeee---------->$e");
    }
    try {
      CardTokenParams cardParams = CardTokenParams(
        type: TokenType.Card,
        name: cardHolderNameController.text,
        currency: "USD",
      );
      TokenData token = await Stripe.instance.createToken(
        CreateTokenParams.card(params: cardParams),
      );

      if (token != null) {
        debugPrint("Flutter Stripe token  ${token.toJson()}");
        addCardApiCall(token.id, token.card?.id);
      }
    } on StripeException catch (e) {
      customLoader.hide();
      showInSnackBar(message: "${e.error.message}");
    }
  }

  addCardApiCall(tokenId, cardId) async {
    try {
      final response = DioClient().post(
        "/api/user/add-card",
        skipAuth: false,
        data: {
          "card_number": cardNumberController.text,
          "token": tokenId,
          "card_id": cardId,
        },
      );

      errorMessageResponseModel =
          ErrorMessageResponseModel.fromJson(await response);

      customLoader.hide();
      Get.back(result: true);
      showInSnackBar(message: errorMessageResponseModel.message.toString());
    } catch (e, str) {
      customLoader.hide();
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/rating/rating-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
}
