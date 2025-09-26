
import 'package:platform20/app/modules/wallet/model/bank_account_list_model.dart';
import 'package:platform20/export.dart';
import '../model/wallet_details_model.dart';
import '../model/wallet_transcation_model.dart';
import '../model/wallet_transcation_model.dart';
import '../model/wallet_withdraw_model.dart';

class WalletController extends GetxController {
  RxInt selectedTab = 0.obs;
  int page = 0;
  var isTextFieldVisible = false.obs;
  RxList<bool> bankAccount = <bool>[].obs;
  RxString defaultBank = "".obs;
  RxList<BankAccountList>? bankServiceList = <BankAccountList>[].obs;
  TextEditingController priceController = TextEditingController();
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
    hitWalletDetailsApi();
    hitWalletTransactionListApi();
    hitTransactionAccountListApi();
  }

  void toggleTextFieldVisibility() {
    isTextFieldVisible.value = !isTextFieldVisible.value;
  }


  Rx<WalletDetailModel> walletDetailsModel = WalletDetailModel().obs;
  Rx<WalletModelTransactionResponseModel> walletModelTransactionResponseModel = WalletModelTransactionResponseModel().obs;
  Rx<WalletWithdrawalModelResponse> walletWithdrawalModelResponse = WalletWithdrawalModelResponse().obs;

  RxList<WalletModelTransactionDataModel> transctionListType = <WalletModelTransactionDataModel>[].obs;
  RxList<WalletWithDrawalModelList> withDrawListType = <WalletWithDrawalModelList>[].obs;
  // RxList<dynamic> withDrawal = <WalletModelTransactionDataModel>[].obs;

  Future<void> hitWalletDetailsApi() async {

    try {

      final response = await DioClient().get("/api/wallet/detail", skipAuth: false);

      walletDetailsModel.value = WalletDetailModel.fromJson(await response);

    } catch (e, str) {

      Future.error(NetworkExceptions.getDioException(e, str,"/api/wallet/detail"));
      showInSnackBar(message: NetworkExceptions.messageData);

    }

  }



  hitWalletTransactionListApi() async {
    try {
      final response = DioClient().get(
        "/api/wallet/trasaction-list",
        //queryParameters: {'page':1},
        skipAuth: false,
      );
      walletModelTransactionResponseModel.value = WalletModelTransactionResponseModel.fromJson(await response);
      transctionListType.value = walletModelTransactionResponseModel.value.list ??[];

    } catch (e, str) {
      Future.error(NetworkExceptions.getDioException(e, str,  "/api/wallet/trasaction-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitWalletWithDrawalList() async {
    try {
      final response = DioClient().get(
        "/api/wallet/withdrawal-list",
        queryParameters: {},
        skipAuth: false,
      );
      walletWithdrawalModelResponse.value = WalletWithdrawalModelResponse.fromJson(await response);
      withDrawListType.value = walletWithdrawalModelResponse.value.list ??[];
    } catch (e, str) {
      Future.error(NetworkExceptions.getDioException(e, str, "/api/wallet/withdrawal-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
  

  hitWithdrawMoney({amount,bankAccountID}) async {
    var requestModal = {
      "WalletWithdrawal[amount]": amount,
      "WalletWithdrawal[bank_account_id]": bankAccountID,
    };
    try{
      final response = DioClient().post(
        "/api/wallet/withdrawal-request",
        data: FormData.fromMap(requestModal),
        skipAuth: false,
      );
      // await hitWalletWithDrawalList();
    }catch(e, str){
      Future.error(NetworkExceptions.getDioException(e, str, "/api/wallet/withdrawal-request"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitTransactionAccountListApi() async {
    customLoader.show(Get.context);
    try {
      DioClient().get(
        "/api/transaction/account-list",
        skipAuth: false,
        queryParameters: {"page": '0'},
      ).then((value) {
        print("value ${value}");
        BankAccountModel bankAccountListingModel =
        BankAccountModel.fromJson(value);
        bankServiceList?.value = bankAccountListingModel.list ?? [];
        updateBankAccount();
      });
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/transaction/account-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    } finally {
      customLoader.hide();
    }
  }

  void selectBankAccount(int index) {
    print("index${index}");

    for(int i=0;i<bankServiceList!.length;i++){
      print(i);
      if(index == i){
        print(i);
        bankAccount[i] = true;
      }else{
        print(i);
        bankAccount[i] = false;
      }
    }
    update();
    print("bankAccount ${bankAccount.value}");
  }


  void updateBankAccount() {
    bankAccount.value = List.generate(bankServiceList!.length, (index) => bankServiceList?[index].typeId == 1 ? true : false);
    update();
  }


}
