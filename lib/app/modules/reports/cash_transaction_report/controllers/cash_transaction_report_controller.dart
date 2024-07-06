import 'package:get/get.dart';

import '../data/cash_transaction_mock_model.dart';

class CashTransactionReportController extends GetxController {
  List<CashTransaction> transactionList = [];

  Future<void> _mockCallingApi(Map<String, dynamic> response) async {
    final _data = CashTransactionMockModel.fromJson(response);
    transactionList = _data.data ?? [];
    update();
  }

  @override
  void onInit() async {
    await _mockCallingApi(_transactionMockData);
    super.onInit();
  }
}

final _transactionMockData = {
  "data": [
    {
      "customerName": "Jamison",
      "txnType": "Purchase",
      "txnDate": "2023-09-19T18:55:40.249Z",
      "txnAmount": 2154,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363a47", "amount": 472},
        {"invoiceNumber": "6688cc156711f70429363a48", "amount": 240},
        {"invoiceNumber": "6688cc156711f70429363a49", "amount": 439},
        {"invoiceNumber": "6688cc156711f70429363a4a", "amount": 273},
        {"invoiceNumber": "6688cc156711f70429363a4b", "amount": 359},
        {"invoiceNumber": "6688cc156711f70429363a4c", "amount": 217},
        {"invoiceNumber": "6688cc156711f70429363a4d", "amount": 339},
        {"invoiceNumber": "6688cc156711f70429363a4e", "amount": 325},
        {"invoiceNumber": "6688cc156711f70429363a4f", "amount": 282},
        {"invoiceNumber": "6688cc156711f70429363a50", "amount": 286}
      ]
    },
    {
      "customerName": "Ewell",
      "txnType": "Purchase",
      "txnDate": "2020-02-03T22:28:01.103Z",
      "txnAmount": 703,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363a51", "amount": 413},
        {"invoiceNumber": "6688cc156711f70429363a52", "amount": 219},
        {"invoiceNumber": "6688cc156711f70429363a53", "amount": 385},
        {"invoiceNumber": "6688cc156711f70429363a54", "amount": 495},
        {"invoiceNumber": "6688cc156711f70429363a55", "amount": 415},
        {"invoiceNumber": "6688cc156711f70429363a56", "amount": 360},
        {"invoiceNumber": "6688cc156711f70429363a57", "amount": 333},
        {"invoiceNumber": "6688cc156711f70429363a58", "amount": 202},
        {"invoiceNumber": "6688cc156711f70429363a59", "amount": 357},
        {"invoiceNumber": "6688cc156711f70429363a5a", "amount": 361}
      ]
    },
    {
      "customerName": "Josiane",
      "txnType": "Sales",
      "txnDate": "2020-12-21T16:47:58.074Z",
      "txnAmount": 1860,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363a5b", "amount": 236},
        {"invoiceNumber": "6688cc156711f70429363a5c", "amount": 276},
        {"invoiceNumber": "6688cc156711f70429363a5d", "amount": 254},
        {"invoiceNumber": "6688cc156711f70429363a5e", "amount": 373},
        {"invoiceNumber": "6688cc156711f70429363a5f", "amount": 222},
        {"invoiceNumber": "6688cc156711f70429363a60", "amount": 417},
        {"invoiceNumber": "6688cc156711f70429363a61", "amount": 250},
        {"invoiceNumber": "6688cc156711f70429363a62", "amount": 422},
        {"invoiceNumber": "6688cc156711f70429363a63", "amount": 412}
      ]
    },
    {
      "customerName": "Margaret",
      "txnType": "Sales",
      "txnDate": "2021-08-19T22:06:43.920Z",
      "txnAmount": 3773,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363a64", "amount": 247},
        {"invoiceNumber": "6688cc156711f70429363a65", "amount": 314},
        {"invoiceNumber": "6688cc156711f70429363a66", "amount": 213},
        {"invoiceNumber": "6688cc156711f70429363a67", "amount": 275},
        {"invoiceNumber": "6688cc156711f70429363a68", "amount": 281},
        {"invoiceNumber": "6688cc156711f70429363a69", "amount": 251},
        {"invoiceNumber": "6688cc156711f70429363a6a", "amount": 446},
        {"invoiceNumber": "6688cc156711f70429363a6b", "amount": 221}
      ]
    },
    {
      "customerName": "Frederic",
      "txnType": "Sales",
      "txnDate": "2023-06-14T14:47:07.407Z",
      "txnAmount": 4155,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363a6c", "amount": 318},
        {"invoiceNumber": "6688cc156711f70429363a6d", "amount": 272},
        {"invoiceNumber": "6688cc156711f70429363a6e", "amount": 393},
        {"invoiceNumber": "6688cc156711f70429363a6f", "amount": 274},
        {"invoiceNumber": "6688cc156711f70429363a70", "amount": 206},
        {"invoiceNumber": "6688cc156711f70429363a71", "amount": 332},
        {"invoiceNumber": "6688cc156711f70429363a72", "amount": 334}
      ]
    },
    {
      "customerName": "Chaim",
      "txnType": "Sales",
      "txnDate": "2023-12-26T13:08:25.229Z",
      "txnAmount": 2731,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363a73", "amount": 432},
        {"invoiceNumber": "6688cc156711f70429363a74", "amount": 429},
        {"invoiceNumber": "6688cc156711f70429363a75", "amount": 391},
        {"invoiceNumber": "6688cc156711f70429363a76", "amount": 246},
        {"invoiceNumber": "6688cc156711f70429363a77", "amount": 275},
        {"invoiceNumber": "6688cc156711f70429363a78", "amount": 334},
        {"invoiceNumber": "6688cc156711f70429363a79", "amount": 472},
        {"invoiceNumber": "6688cc156711f70429363a7a", "amount": 246},
        {"invoiceNumber": "6688cc156711f70429363a7b", "amount": 318}
      ]
    },
    {
      "customerName": "Geo",
      "txnType": "Sales",
      "txnDate": "2020-11-07T04:31:04.099Z",
      "txnAmount": 1818,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363a7c", "amount": 220},
        {"invoiceNumber": "6688cc156711f70429363a7d", "amount": 439},
        {"invoiceNumber": "6688cc156711f70429363a7e", "amount": 450},
        {"invoiceNumber": "6688cc156711f70429363a7f", "amount": 236},
        {"invoiceNumber": "6688cc156711f70429363a80", "amount": 214},
        {"invoiceNumber": "6688cc156711f70429363a81", "amount": 439},
        {"invoiceNumber": "6688cc156711f70429363a82", "amount": 382}
      ]
    },
    {
      "customerName": "Antone",
      "txnType": "Sales",
      "txnDate": "2023-02-03T07:58:17.050Z",
      "txnAmount": 3280,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363a83", "amount": 297},
        {"invoiceNumber": "6688cc156711f70429363a84", "amount": 362},
        {"invoiceNumber": "6688cc156711f70429363a85", "amount": 489},
        {"invoiceNumber": "6688cc156711f70429363a86", "amount": 310},
        {"invoiceNumber": "6688cc156711f70429363a87", "amount": 283},
        {"invoiceNumber": "6688cc156711f70429363a88", "amount": 386},
        {"invoiceNumber": "6688cc156711f70429363a89", "amount": 480},
        {"invoiceNumber": "6688cc156711f70429363a8a", "amount": 422},
        {"invoiceNumber": "6688cc156711f70429363a8b", "amount": 291}
      ]
    },
    {
      "customerName": "Alessia",
      "txnType": "Purchase",
      "txnDate": "2021-02-11T17:18:54.681Z",
      "txnAmount": 1065,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363a8c", "amount": 222},
        {"invoiceNumber": "6688cc156711f70429363a8d", "amount": 376},
        {"invoiceNumber": "6688cc156711f70429363a8e", "amount": 395},
        {"invoiceNumber": "6688cc156711f70429363a8f", "amount": 417},
        {"invoiceNumber": "6688cc156711f70429363a90", "amount": 489},
        {"invoiceNumber": "6688cc156711f70429363a91", "amount": 312},
        {"invoiceNumber": "6688cc156711f70429363a92", "amount": 489},
        {"invoiceNumber": "6688cc156711f70429363a93", "amount": 346}
      ]
    },
    {
      "customerName": "Herman",
      "txnType": "Purchase",
      "txnDate": "2023-10-15T00:50:12.243Z",
      "txnAmount": 3947,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363a94", "amount": 267},
        {"invoiceNumber": "6688cc156711f70429363a95", "amount": 439},
        {"invoiceNumber": "6688cc156711f70429363a96", "amount": 339},
        {"invoiceNumber": "6688cc156711f70429363a97", "amount": 478},
        {"invoiceNumber": "6688cc156711f70429363a98", "amount": 452},
        {"invoiceNumber": "6688cc156711f70429363a99", "amount": 364},
        {"invoiceNumber": "6688cc156711f70429363a9a", "amount": 272},
        {"invoiceNumber": "6688cc156711f70429363a9b", "amount": 414},
        {"invoiceNumber": "6688cc156711f70429363a9c", "amount": 227}
      ]
    },
    {
      "customerName": "Orlo",
      "txnType": "Purchase",
      "txnDate": "2022-11-03T19:38:31.184Z",
      "txnAmount": 1605,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363a9d", "amount": 356},
        {"invoiceNumber": "6688cc156711f70429363a9e", "amount": 471},
        {"invoiceNumber": "6688cc156711f70429363a9f", "amount": 210},
        {"invoiceNumber": "6688cc156711f70429363aa0", "amount": 202},
        {"invoiceNumber": "6688cc156711f70429363aa1", "amount": 290},
        {"invoiceNumber": "6688cc156711f70429363aa2", "amount": 277},
        {"invoiceNumber": "6688cc156711f70429363aa3", "amount": 240},
        {"invoiceNumber": "6688cc156711f70429363aa4", "amount": 378},
        {"invoiceNumber": "6688cc156711f70429363aa5", "amount": 432},
        {"invoiceNumber": "6688cc156711f70429363aa6", "amount": 366}
      ]
    },
    {
      "customerName": "Celestine",
      "txnType": "Purchase",
      "txnDate": "2021-08-11T00:05:33.888Z",
      "txnAmount": 2533,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363aa7", "amount": 320},
        {"invoiceNumber": "6688cc156711f70429363aa8", "amount": 248},
        {"invoiceNumber": "6688cc156711f70429363aa9", "amount": 348},
        {"invoiceNumber": "6688cc156711f70429363aaa", "amount": 343},
        {"invoiceNumber": "6688cc156711f70429363aab", "amount": 201},
        {"invoiceNumber": "6688cc156711f70429363aac", "amount": 457},
        {"invoiceNumber": "6688cc156711f70429363aad", "amount": 306},
        {"invoiceNumber": "6688cc156711f70429363aae", "amount": 286},
        {"invoiceNumber": "6688cc156711f70429363aaf", "amount": 426},
        {"invoiceNumber": "6688cc156711f70429363ab0", "amount": 303}
      ]
    },
    {
      "customerName": "Molly",
      "txnType": "Purchase",
      "txnDate": "2022-05-27T21:49:05.633Z",
      "txnAmount": 1142,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363ab1", "amount": 283},
        {"invoiceNumber": "6688cc156711f70429363ab2", "amount": 447},
        {"invoiceNumber": "6688cc156711f70429363ab3", "amount": 296},
        {"invoiceNumber": "6688cc156711f70429363ab4", "amount": 291},
        {"invoiceNumber": "6688cc156711f70429363ab5", "amount": 340},
        {"invoiceNumber": "6688cc156711f70429363ab6", "amount": 312},
        {"invoiceNumber": "6688cc156711f70429363ab7", "amount": 497}
      ]
    },
    {
      "customerName": "Anita",
      "txnType": "Sales",
      "txnDate": "2021-07-08T05:25:31.206Z",
      "txnAmount": 2535,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363ab8", "amount": 317},
        {"invoiceNumber": "6688cc156711f70429363ab9", "amount": 245},
        {"invoiceNumber": "6688cc156711f70429363aba", "amount": 376},
        {"invoiceNumber": "6688cc156711f70429363abb", "amount": 282},
        {"invoiceNumber": "6688cc156711f70429363abc", "amount": 470}
      ]
    },
    {
      "customerName": "Germaine",
      "txnType": "Purchase",
      "txnDate": "2022-04-16T18:11:50.334Z",
      "txnAmount": 849,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363abd", "amount": 315},
        {"invoiceNumber": "6688cc156711f70429363abe", "amount": 280},
        {"invoiceNumber": "6688cc156711f70429363abf", "amount": 215},
        {"invoiceNumber": "6688cc156711f70429363ac0", "amount": 250},
        {"invoiceNumber": "6688cc156711f70429363ac1", "amount": 283},
        {"invoiceNumber": "6688cc156711f70429363ac2", "amount": 404}
      ]
    },
    {
      "customerName": "Kailee",
      "txnType": "Purchase",
      "txnDate": "2023-02-23T12:44:04.290Z",
      "txnAmount": 2221,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363ac3", "amount": 421},
        {"invoiceNumber": "6688cc156711f70429363ac4", "amount": 258},
        {"invoiceNumber": "6688cc156711f70429363ac5", "amount": 423},
        {"invoiceNumber": "6688cc156711f70429363ac6", "amount": 382},
        {"invoiceNumber": "6688cc156711f70429363ac7", "amount": 233},
        {"invoiceNumber": "6688cc156711f70429363ac8", "amount": 275},
        {"invoiceNumber": "6688cc156711f70429363ac9", "amount": 252},
        {"invoiceNumber": "6688cc156711f70429363aca", "amount": 454}
      ]
    },
    {
      "customerName": "Gustave",
      "txnType": "Sales",
      "txnDate": "2022-03-20T12:43:32.208Z",
      "txnAmount": 3447,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363acb", "amount": 371},
        {"invoiceNumber": "6688cc156711f70429363acc", "amount": 300},
        {"invoiceNumber": "6688cc156711f70429363acd", "amount": 306},
        {"invoiceNumber": "6688cc156711f70429363ace", "amount": 292},
        {"invoiceNumber": "6688cc156711f70429363acf", "amount": 244},
        {"invoiceNumber": "6688cc156711f70429363ad0", "amount": 455}
      ]
    },
    {
      "customerName": "Weston",
      "txnType": "Sales",
      "txnDate": "2022-11-03T07:59:36.521Z",
      "txnAmount": 2366,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363ad1", "amount": 448},
        {"invoiceNumber": "6688cc156711f70429363ad2", "amount": 436},
        {"invoiceNumber": "6688cc156711f70429363ad3", "amount": 343},
        {"invoiceNumber": "6688cc156711f70429363ad4", "amount": 366},
        {"invoiceNumber": "6688cc156711f70429363ad5", "amount": 277},
        {"invoiceNumber": "6688cc156711f70429363ad6", "amount": 396},
        {"invoiceNumber": "6688cc156711f70429363ad7", "amount": 232},
        {"invoiceNumber": "6688cc156711f70429363ad8", "amount": 452},
        {"invoiceNumber": "6688cc156711f70429363ad9", "amount": 375},
        {"invoiceNumber": "6688cc156711f70429363ada", "amount": 344}
      ]
    },
    {
      "customerName": "Florian",
      "txnType": "Purchase",
      "txnDate": "2021-12-23T23:33:44.124Z",
      "txnAmount": 689,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363adb", "amount": 467},
        {"invoiceNumber": "6688cc156711f70429363adc", "amount": 495},
        {"invoiceNumber": "6688cc156711f70429363add", "amount": 410},
        {"invoiceNumber": "6688cc156711f70429363ade", "amount": 379},
        {"invoiceNumber": "6688cc156711f70429363adf", "amount": 285},
        {"invoiceNumber": "6688cc156711f70429363ae0", "amount": 244},
        {"invoiceNumber": "6688cc156711f70429363ae1", "amount": 333}
      ]
    },
    {
      "customerName": "Isidro",
      "txnType": "Purchase",
      "txnDate": "2020-05-31T22:36:30.620Z",
      "txnAmount": 2326,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363ae2", "amount": 379},
        {"invoiceNumber": "6688cc156711f70429363ae3", "amount": 255},
        {"invoiceNumber": "6688cc156711f70429363ae4", "amount": 213},
        {"invoiceNumber": "6688cc156711f70429363ae5", "amount": 446},
        {"invoiceNumber": "6688cc156711f70429363ae6", "amount": 297}
      ]
    },
    {
      "customerName": "Vivienne",
      "txnType": "Purchase",
      "txnDate": "2022-11-29T07:37:24.467Z",
      "txnAmount": 2233,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363ae7", "amount": 216},
        {"invoiceNumber": "6688cc156711f70429363ae8", "amount": 286},
        {"invoiceNumber": "6688cc156711f70429363ae9", "amount": 493},
        {"invoiceNumber": "6688cc156711f70429363aea", "amount": 222},
        {"invoiceNumber": "6688cc156711f70429363aeb", "amount": 326},
        {"invoiceNumber": "6688cc156711f70429363aec", "amount": 473}
      ]
    },
    {
      "customerName": "Annabell",
      "txnType": "Purchase",
      "txnDate": "2023-11-04T16:09:01.660Z",
      "txnAmount": 2581,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363aed", "amount": 258},
        {"invoiceNumber": "6688cc156711f70429363aee", "amount": 333},
        {"invoiceNumber": "6688cc156711f70429363aef", "amount": 491},
        {"invoiceNumber": "6688cc156711f70429363af0", "amount": 282},
        {"invoiceNumber": "6688cc156711f70429363af1", "amount": 269}
      ]
    },
    {
      "customerName": "Ottis",
      "txnType": "Purchase",
      "txnDate": "2023-11-07T19:24:26.637Z",
      "txnAmount": 4207,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363af2", "amount": 222},
        {"invoiceNumber": "6688cc156711f70429363af3", "amount": 398},
        {"invoiceNumber": "6688cc156711f70429363af4", "amount": 275},
        {"invoiceNumber": "6688cc156711f70429363af5", "amount": 474},
        {"invoiceNumber": "6688cc156711f70429363af6", "amount": 387},
        {"invoiceNumber": "6688cc156711f70429363af7", "amount": 252},
        {"invoiceNumber": "6688cc156711f70429363af8", "amount": 443},
        {"invoiceNumber": "6688cc156711f70429363af9", "amount": 319},
        {"invoiceNumber": "6688cc156711f70429363afa", "amount": 493}
      ]
    },
    {
      "customerName": "Serena",
      "txnType": "Purchase",
      "txnDate": "2022-11-04T16:53:21.518Z",
      "txnAmount": 2769,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363afb", "amount": 318},
        {"invoiceNumber": "6688cc156711f70429363afc", "amount": 372},
        {"invoiceNumber": "6688cc156711f70429363afd", "amount": 379},
        {"invoiceNumber": "6688cc156711f70429363afe", "amount": 392},
        {"invoiceNumber": "6688cc156711f70429363aff", "amount": 242}
      ]
    },
    {
      "customerName": "Emmanuelle",
      "txnType": "Purchase",
      "txnDate": "2023-02-13T07:16:59.302Z",
      "txnAmount": 4278,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b00", "amount": 455},
        {"invoiceNumber": "6688cc156711f70429363b01", "amount": 330},
        {"invoiceNumber": "6688cc156711f70429363b02", "amount": 249},
        {"invoiceNumber": "6688cc156711f70429363b03", "amount": 334},
        {"invoiceNumber": "6688cc156711f70429363b04", "amount": 463},
        {"invoiceNumber": "6688cc156711f70429363b05", "amount": 360}
      ]
    },
    {
      "customerName": "Earl",
      "txnType": "Purchase",
      "txnDate": "2021-09-16T16:46:46.007Z",
      "txnAmount": 3504,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b06", "amount": 482},
        {"invoiceNumber": "6688cc156711f70429363b07", "amount": 367},
        {"invoiceNumber": "6688cc156711f70429363b08", "amount": 465},
        {"invoiceNumber": "6688cc156711f70429363b09", "amount": 223},
        {"invoiceNumber": "6688cc156711f70429363b0a", "amount": 216},
        {"invoiceNumber": "6688cc156711f70429363b0b", "amount": 295},
        {"invoiceNumber": "6688cc156711f70429363b0c", "amount": 313},
        {"invoiceNumber": "6688cc156711f70429363b0d", "amount": 204}
      ]
    },
    {
      "customerName": "Laurianne",
      "txnType": "Purchase",
      "txnDate": "2021-06-27T09:36:22.830Z",
      "txnAmount": 2794,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b0e", "amount": 206},
        {"invoiceNumber": "6688cc156711f70429363b0f", "amount": 302},
        {"invoiceNumber": "6688cc156711f70429363b10", "amount": 203},
        {"invoiceNumber": "6688cc156711f70429363b11", "amount": 272},
        {"invoiceNumber": "6688cc156711f70429363b12", "amount": 461},
        {"invoiceNumber": "6688cc156711f70429363b13", "amount": 210}
      ]
    },
    {
      "customerName": "Kaya",
      "txnType": "Purchase",
      "txnDate": "2023-11-26T14:51:50.002Z",
      "txnAmount": 3340,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b14", "amount": 402},
        {"invoiceNumber": "6688cc156711f70429363b15", "amount": 320},
        {"invoiceNumber": "6688cc156711f70429363b16", "amount": 300},
        {"invoiceNumber": "6688cc156711f70429363b17", "amount": 430},
        {"invoiceNumber": "6688cc156711f70429363b18", "amount": 300},
        {"invoiceNumber": "6688cc156711f70429363b19", "amount": 459}
      ]
    },
    {
      "customerName": "Gianni",
      "txnType": "Sales",
      "txnDate": "2020-09-01T05:36:10.870Z",
      "txnAmount": 2854,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b1a", "amount": 386},
        {"invoiceNumber": "6688cc156711f70429363b1b", "amount": 322},
        {"invoiceNumber": "6688cc156711f70429363b1c", "amount": 259},
        {"invoiceNumber": "6688cc156711f70429363b1d", "amount": 335},
        {"invoiceNumber": "6688cc156711f70429363b1e", "amount": 281}
      ]
    },
    {
      "customerName": "Arnoldo",
      "txnType": "Sales",
      "txnDate": "2023-05-01T19:51:25.268Z",
      "txnAmount": 4225,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b1f", "amount": 463},
        {"invoiceNumber": "6688cc156711f70429363b20", "amount": 423},
        {"invoiceNumber": "6688cc156711f70429363b21", "amount": 452},
        {"invoiceNumber": "6688cc156711f70429363b22", "amount": 413},
        {"invoiceNumber": "6688cc156711f70429363b23", "amount": 218},
        {"invoiceNumber": "6688cc156711f70429363b24", "amount": 293},
        {"invoiceNumber": "6688cc156711f70429363b25", "amount": 300},
        {"invoiceNumber": "6688cc156711f70429363b26", "amount": 431},
        {"invoiceNumber": "6688cc156711f70429363b27", "amount": 214}
      ]
    },
    {
      "customerName": "Samara",
      "txnType": "Sales",
      "txnDate": "2020-05-22T09:39:24.670Z",
      "txnAmount": 1040,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b28", "amount": 226},
        {"invoiceNumber": "6688cc156711f70429363b29", "amount": 471},
        {"invoiceNumber": "6688cc156711f70429363b2a", "amount": 406},
        {"invoiceNumber": "6688cc156711f70429363b2b", "amount": 377},
        {"invoiceNumber": "6688cc156711f70429363b2c", "amount": 485},
        {"invoiceNumber": "6688cc156711f70429363b2d", "amount": 302},
        {"invoiceNumber": "6688cc156711f70429363b2e", "amount": 275},
        {"invoiceNumber": "6688cc156711f70429363b2f", "amount": 489},
        {"invoiceNumber": "6688cc156711f70429363b30", "amount": 251}
      ]
    },
    {
      "customerName": "Omer",
      "txnType": "Sales",
      "txnDate": "2021-04-06T01:15:38.048Z",
      "txnAmount": 4622,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b31", "amount": 247},
        {"invoiceNumber": "6688cc156711f70429363b32", "amount": 328},
        {"invoiceNumber": "6688cc156711f70429363b33", "amount": 485},
        {"invoiceNumber": "6688cc156711f70429363b34", "amount": 284},
        {"invoiceNumber": "6688cc156711f70429363b35", "amount": 218},
        {"invoiceNumber": "6688cc156711f70429363b36", "amount": 440}
      ]
    },
    {
      "customerName": "Howard",
      "txnType": "Purchase",
      "txnDate": "2020-05-11T18:49:02.933Z",
      "txnAmount": 3121,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b37", "amount": 498},
        {"invoiceNumber": "6688cc156711f70429363b38", "amount": 346},
        {"invoiceNumber": "6688cc156711f70429363b39", "amount": 399},
        {"invoiceNumber": "6688cc156711f70429363b3a", "amount": 482},
        {"invoiceNumber": "6688cc156711f70429363b3b", "amount": 481},
        {"invoiceNumber": "6688cc156711f70429363b3c", "amount": 424}
      ]
    },
    {
      "customerName": "Lonzo",
      "txnType": "Sales",
      "txnDate": "2023-04-12T03:15:24.714Z",
      "txnAmount": 1919,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b3d", "amount": 366},
        {"invoiceNumber": "6688cc156711f70429363b3e", "amount": 400},
        {"invoiceNumber": "6688cc156711f70429363b3f", "amount": 406},
        {"invoiceNumber": "6688cc156711f70429363b40", "amount": 397},
        {"invoiceNumber": "6688cc156711f70429363b41", "amount": 343},
        {"invoiceNumber": "6688cc156711f70429363b42", "amount": 429},
        {"invoiceNumber": "6688cc156711f70429363b43", "amount": 242},
        {"invoiceNumber": "6688cc156711f70429363b44", "amount": 308},
        {"invoiceNumber": "6688cc156711f70429363b45", "amount": 450},
        {"invoiceNumber": "6688cc156711f70429363b46", "amount": 444}
      ]
    },
    {
      "customerName": "Efrain",
      "txnType": "Sales",
      "txnDate": "2022-10-05T22:00:47.063Z",
      "txnAmount": 2439,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b47", "amount": 421},
        {"invoiceNumber": "6688cc156711f70429363b48", "amount": 330},
        {"invoiceNumber": "6688cc156711f70429363b49", "amount": 364},
        {"invoiceNumber": "6688cc156711f70429363b4a", "amount": 303},
        {"invoiceNumber": "6688cc156711f70429363b4b", "amount": 228},
        {"invoiceNumber": "6688cc156711f70429363b4c", "amount": 242},
        {"invoiceNumber": "6688cc156711f70429363b4d", "amount": 418},
        {"invoiceNumber": "6688cc156711f70429363b4e", "amount": 205},
        {"invoiceNumber": "6688cc156711f70429363b4f", "amount": 303}
      ]
    },
    {
      "customerName": "Antonetta",
      "txnType": "Purchase",
      "txnDate": "2023-03-05T13:17:55.076Z",
      "txnAmount": 4877,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b50", "amount": 422},
        {"invoiceNumber": "6688cc156711f70429363b51", "amount": 302},
        {"invoiceNumber": "6688cc156711f70429363b52", "amount": 297},
        {"invoiceNumber": "6688cc156711f70429363b53", "amount": 370},
        {"invoiceNumber": "6688cc156711f70429363b54", "amount": 496},
        {"invoiceNumber": "6688cc156711f70429363b55", "amount": 213},
        {"invoiceNumber": "6688cc156711f70429363b56", "amount": 341},
        {"invoiceNumber": "6688cc156711f70429363b57", "amount": 466},
        {"invoiceNumber": "6688cc156711f70429363b58", "amount": 252}
      ]
    },
    {
      "customerName": "Ottilie",
      "txnType": "Sales",
      "txnDate": "2022-03-19T09:49:23.502Z",
      "txnAmount": 4436,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b59", "amount": 271},
        {"invoiceNumber": "6688cc156711f70429363b5a", "amount": 294},
        {"invoiceNumber": "6688cc156711f70429363b5b", "amount": 240},
        {"invoiceNumber": "6688cc156711f70429363b5c", "amount": 218},
        {"invoiceNumber": "6688cc156711f70429363b5d", "amount": 440},
        {"invoiceNumber": "6688cc156711f70429363b5e", "amount": 402},
        {"invoiceNumber": "6688cc156711f70429363b5f", "amount": 324}
      ]
    },
    {
      "customerName": "Keanu",
      "txnType": "Sales",
      "txnDate": "2022-02-09T04:48:08.814Z",
      "txnAmount": 4458,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b60", "amount": 266},
        {"invoiceNumber": "6688cc156711f70429363b61", "amount": 378},
        {"invoiceNumber": "6688cc156711f70429363b62", "amount": 373},
        {"invoiceNumber": "6688cc156711f70429363b63", "amount": 235},
        {"invoiceNumber": "6688cc156711f70429363b64", "amount": 348},
        {"invoiceNumber": "6688cc156711f70429363b65", "amount": 282},
        {"invoiceNumber": "6688cc156711f70429363b66", "amount": 210},
        {"invoiceNumber": "6688cc156711f70429363b67", "amount": 209},
        {"invoiceNumber": "6688cc156711f70429363b68", "amount": 225}
      ]
    },
    {
      "customerName": "Darron",
      "txnType": "Purchase",
      "txnDate": "2023-02-06T09:15:19.568Z",
      "txnAmount": 1415,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b69", "amount": 403},
        {"invoiceNumber": "6688cc156711f70429363b6a", "amount": 331},
        {"invoiceNumber": "6688cc156711f70429363b6b", "amount": 249},
        {"invoiceNumber": "6688cc156711f70429363b6c", "amount": 325},
        {"invoiceNumber": "6688cc156711f70429363b6d", "amount": 330},
        {"invoiceNumber": "6688cc156711f70429363b6e", "amount": 426},
        {"invoiceNumber": "6688cc156711f70429363b6f", "amount": 230},
        {"invoiceNumber": "6688cc156711f70429363b70", "amount": 204},
        {"invoiceNumber": "6688cc156711f70429363b71", "amount": 356},
        {"invoiceNumber": "6688cc156711f70429363b72", "amount": 393}
      ]
    },
    {
      "customerName": "Chad",
      "txnType": "Purchase",
      "txnDate": "2023-05-28T05:54:35.388Z",
      "txnAmount": 2549,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b73", "amount": 255},
        {"invoiceNumber": "6688cc156711f70429363b74", "amount": 408},
        {"invoiceNumber": "6688cc156711f70429363b75", "amount": 318},
        {"invoiceNumber": "6688cc156711f70429363b76", "amount": 405},
        {"invoiceNumber": "6688cc156711f70429363b77", "amount": 411},
        {"invoiceNumber": "6688cc156711f70429363b78", "amount": 472},
        {"invoiceNumber": "6688cc156711f70429363b79", "amount": 421},
        {"invoiceNumber": "6688cc156711f70429363b7a", "amount": 376}
      ]
    },
    {
      "customerName": "Onie",
      "txnType": "Sales",
      "txnDate": "2021-10-21T10:33:20.427Z",
      "txnAmount": 2548,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b7b", "amount": 391},
        {"invoiceNumber": "6688cc156711f70429363b7c", "amount": 249},
        {"invoiceNumber": "6688cc156711f70429363b7d", "amount": 248},
        {"invoiceNumber": "6688cc156711f70429363b7e", "amount": 493},
        {"invoiceNumber": "6688cc156711f70429363b7f", "amount": 273},
        {"invoiceNumber": "6688cc156711f70429363b80", "amount": 424}
      ]
    },
    {
      "customerName": "Jailyn",
      "txnType": "Purchase",
      "txnDate": "2021-02-11T13:06:11.297Z",
      "txnAmount": 2074,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b81", "amount": 228},
        {"invoiceNumber": "6688cc156711f70429363b82", "amount": 433},
        {"invoiceNumber": "6688cc156711f70429363b83", "amount": 220},
        {"invoiceNumber": "6688cc156711f70429363b84", "amount": 298},
        {"invoiceNumber": "6688cc156711f70429363b85", "amount": 455}
      ]
    },
    {
      "customerName": "Henriette",
      "txnType": "Sales",
      "txnDate": "2021-05-16T01:00:01.345Z",
      "txnAmount": 986,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b86", "amount": 313},
        {"invoiceNumber": "6688cc156711f70429363b87", "amount": 483},
        {"invoiceNumber": "6688cc156711f70429363b88", "amount": 448},
        {"invoiceNumber": "6688cc156711f70429363b89", "amount": 333},
        {"invoiceNumber": "6688cc156711f70429363b8a", "amount": 493},
        {"invoiceNumber": "6688cc156711f70429363b8b", "amount": 249},
        {"invoiceNumber": "6688cc156711f70429363b8c", "amount": 438},
        {"invoiceNumber": "6688cc156711f70429363b8d", "amount": 290}
      ]
    },
    {
      "customerName": "Wilmer",
      "txnType": "Purchase",
      "txnDate": "2021-04-16T12:02:19.082Z",
      "txnAmount": 2685,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b8e", "amount": 390},
        {"invoiceNumber": "6688cc156711f70429363b8f", "amount": 270},
        {"invoiceNumber": "6688cc156711f70429363b90", "amount": 498},
        {"invoiceNumber": "6688cc156711f70429363b91", "amount": 294},
        {"invoiceNumber": "6688cc156711f70429363b92", "amount": 257}
      ]
    },
    {
      "customerName": "Parker",
      "txnType": "Sales",
      "txnDate": "2020-11-28T10:18:19.149Z",
      "txnAmount": 3050,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b93", "amount": 241},
        {"invoiceNumber": "6688cc156711f70429363b94", "amount": 210},
        {"invoiceNumber": "6688cc156711f70429363b95", "amount": 483},
        {"invoiceNumber": "6688cc156711f70429363b96", "amount": 474},
        {"invoiceNumber": "6688cc156711f70429363b97", "amount": 342},
        {"invoiceNumber": "6688cc156711f70429363b98", "amount": 299},
        {"invoiceNumber": "6688cc156711f70429363b99", "amount": 210},
        {"invoiceNumber": "6688cc156711f70429363b9a", "amount": 379}
      ]
    },
    {
      "customerName": "Anjali",
      "txnType": "Purchase",
      "txnDate": "2022-08-18T02:44:48.815Z",
      "txnAmount": 521,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363b9b", "amount": 299},
        {"invoiceNumber": "6688cc156711f70429363b9c", "amount": 482},
        {"invoiceNumber": "6688cc156711f70429363b9d", "amount": 326},
        {"invoiceNumber": "6688cc156711f70429363b9e", "amount": 454},
        {"invoiceNumber": "6688cc156711f70429363b9f", "amount": 223},
        {"invoiceNumber": "6688cc156711f70429363ba0", "amount": 494}
      ]
    },
    {
      "customerName": "Laisha",
      "txnType": "Sales",
      "txnDate": "2023-07-28T20:46:22.542Z",
      "txnAmount": 4333,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363ba1", "amount": 343},
        {"invoiceNumber": "6688cc156711f70429363ba2", "amount": 457},
        {"invoiceNumber": "6688cc156711f70429363ba3", "amount": 346},
        {"invoiceNumber": "6688cc156711f70429363ba4", "amount": 459},
        {"invoiceNumber": "6688cc156711f70429363ba5", "amount": 390},
        {"invoiceNumber": "6688cc156711f70429363ba6", "amount": 342},
        {"invoiceNumber": "6688cc156711f70429363ba7", "amount": 335},
        {"invoiceNumber": "6688cc156711f70429363ba8", "amount": 487}
      ]
    },
    {
      "customerName": "Gerry",
      "txnType": "Purchase",
      "txnDate": "2023-11-22T02:18:16.024Z",
      "txnAmount": 2053,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363ba9", "amount": 344},
        {"invoiceNumber": "6688cc156711f70429363baa", "amount": 442},
        {"invoiceNumber": "6688cc156711f70429363bab", "amount": 278},
        {"invoiceNumber": "6688cc156711f70429363bac", "amount": 211},
        {"invoiceNumber": "6688cc156711f70429363bad", "amount": 296}
      ]
    },
    {
      "customerName": "Brianne",
      "txnType": "Sales",
      "txnDate": "2021-12-13T11:39:48.082Z",
      "txnAmount": 2365,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363bae", "amount": 357},
        {"invoiceNumber": "6688cc156711f70429363baf", "amount": 385},
        {"invoiceNumber": "6688cc156711f70429363bb0", "amount": 257},
        {"invoiceNumber": "6688cc156711f70429363bb1", "amount": 288},
        {"invoiceNumber": "6688cc156711f70429363bb2", "amount": 450},
        {"invoiceNumber": "6688cc156711f70429363bb3", "amount": 315},
        {"invoiceNumber": "6688cc156711f70429363bb4", "amount": 499},
        {"invoiceNumber": "6688cc156711f70429363bb5", "amount": 459},
        {"invoiceNumber": "6688cc156711f70429363bb6", "amount": 246},
        {"invoiceNumber": "6688cc156711f70429363bb7", "amount": 269}
      ]
    },
    {
      "customerName": "Ruthie",
      "txnType": "Purchase",
      "txnDate": "2023-09-14T12:02:10.078Z",
      "txnAmount": 2397,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363bb8", "amount": 384},
        {"invoiceNumber": "6688cc156711f70429363bb9", "amount": 347},
        {"invoiceNumber": "6688cc156711f70429363bba", "amount": 231},
        {"invoiceNumber": "6688cc156711f70429363bbb", "amount": 361},
        {"invoiceNumber": "6688cc156711f70429363bbc", "amount": 325},
        {"invoiceNumber": "6688cc156711f70429363bbd", "amount": 268},
        {"invoiceNumber": "6688cc156711f70429363bbe", "amount": 296},
        {"invoiceNumber": "6688cc156711f70429363bbf", "amount": 393},
        {"invoiceNumber": "6688cc156711f70429363bc0", "amount": 431}
      ]
    },
    {
      "customerName": "Abagail",
      "txnType": "Purchase",
      "txnDate": "2021-12-16T14:18:06.563Z",
      "txnAmount": 3548,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363bc1", "amount": 330},
        {"invoiceNumber": "6688cc156711f70429363bc2", "amount": 235},
        {"invoiceNumber": "6688cc156711f70429363bc3", "amount": 454},
        {"invoiceNumber": "6688cc156711f70429363bc4", "amount": 349},
        {"invoiceNumber": "6688cc156711f70429363bc5", "amount": 299},
        {"invoiceNumber": "6688cc156711f70429363bc6", "amount": 233},
        {"invoiceNumber": "6688cc156711f70429363bc7", "amount": 243},
        {"invoiceNumber": "6688cc156711f70429363bc8", "amount": 291},
        {"invoiceNumber": "6688cc156711f70429363bc9", "amount": 216},
        {"invoiceNumber": "6688cc156711f70429363bca", "amount": 384}
      ]
    },
    {
      "customerName": "Deborah",
      "txnType": "Sales",
      "txnDate": "2021-11-20T05:12:39.462Z",
      "txnAmount": 3595,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363bcb", "amount": 352},
        {"invoiceNumber": "6688cc156711f70429363bcc", "amount": 294},
        {"invoiceNumber": "6688cc156711f70429363bcd", "amount": 339},
        {"invoiceNumber": "6688cc156711f70429363bce", "amount": 305},
        {"invoiceNumber": "6688cc156711f70429363bcf", "amount": 216},
        {"invoiceNumber": "6688cc156711f70429363bd0", "amount": 401}
      ]
    },
    {
      "customerName": "Daniela",
      "txnType": "Sales",
      "txnDate": "2023-03-13T12:42:20.401Z",
      "txnAmount": 3194,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363bd1", "amount": 385},
        {"invoiceNumber": "6688cc156711f70429363bd2", "amount": 296},
        {"invoiceNumber": "6688cc156711f70429363bd3", "amount": 246},
        {"invoiceNumber": "6688cc156711f70429363bd4", "amount": 397},
        {"invoiceNumber": "6688cc156711f70429363bd5", "amount": 409},
        {"invoiceNumber": "6688cc156711f70429363bd6", "amount": 313}
      ]
    },
    {
      "customerName": "Norbert",
      "txnType": "Purchase",
      "txnDate": "2022-11-24T23:33:30.487Z",
      "txnAmount": 680,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363bd7", "amount": 324},
        {"invoiceNumber": "6688cc156711f70429363bd8", "amount": 397},
        {"invoiceNumber": "6688cc156711f70429363bd9", "amount": 282},
        {"invoiceNumber": "6688cc156711f70429363bda", "amount": 283},
        {"invoiceNumber": "6688cc156711f70429363bdb", "amount": 354},
        {"invoiceNumber": "6688cc156711f70429363bdc", "amount": 331},
        {"invoiceNumber": "6688cc156711f70429363bdd", "amount": 422},
        {"invoiceNumber": "6688cc156711f70429363bde", "amount": 407},
        {"invoiceNumber": "6688cc156711f70429363bdf", "amount": 250}
      ]
    },
    {
      "customerName": "Fatima",
      "txnType": "Purchase",
      "txnDate": "2023-04-20T01:50:46.631Z",
      "txnAmount": 2375,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363be0", "amount": 377},
        {"invoiceNumber": "6688cc156711f70429363be1", "amount": 335},
        {"invoiceNumber": "6688cc156711f70429363be2", "amount": 221},
        {"invoiceNumber": "6688cc156711f70429363be3", "amount": 390},
        {"invoiceNumber": "6688cc156711f70429363be4", "amount": 389},
        {"invoiceNumber": "6688cc156711f70429363be5", "amount": 307}
      ]
    },
    {
      "customerName": "Guadalupe",
      "txnType": "Purchase",
      "txnDate": "2022-10-08T00:39:44.200Z",
      "txnAmount": 4357,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363be6", "amount": 418},
        {"invoiceNumber": "6688cc156711f70429363be7", "amount": 304},
        {"invoiceNumber": "6688cc156711f70429363be8", "amount": 480},
        {"invoiceNumber": "6688cc156711f70429363be9", "amount": 454},
        {"invoiceNumber": "6688cc156711f70429363bea", "amount": 325}
      ]
    },
    {
      "customerName": "Zechariah",
      "txnType": "Sales",
      "txnDate": "2020-02-07T23:01:01.531Z",
      "txnAmount": 4356,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363beb", "amount": 255},
        {"invoiceNumber": "6688cc156711f70429363bec", "amount": 275},
        {"invoiceNumber": "6688cc156711f70429363bed", "amount": 258},
        {"invoiceNumber": "6688cc156711f70429363bee", "amount": 215},
        {"invoiceNumber": "6688cc156711f70429363bef", "amount": 202},
        {"invoiceNumber": "6688cc156711f70429363bf0", "amount": 231},
        {"invoiceNumber": "6688cc156711f70429363bf1", "amount": 322}
      ]
    },
    {
      "customerName": "Gabriel",
      "txnType": "Sales",
      "txnDate": "2020-06-30T02:53:51.307Z",
      "txnAmount": 669,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363bf2", "amount": 459},
        {"invoiceNumber": "6688cc156711f70429363bf3", "amount": 318},
        {"invoiceNumber": "6688cc156711f70429363bf4", "amount": 221},
        {"invoiceNumber": "6688cc156711f70429363bf5", "amount": 465},
        {"invoiceNumber": "6688cc156711f70429363bf6", "amount": 456},
        {"invoiceNumber": "6688cc156711f70429363bf7", "amount": 443},
        {"invoiceNumber": "6688cc156711f70429363bf8", "amount": 413},
        {"invoiceNumber": "6688cc156711f70429363bf9", "amount": 467}
      ]
    },
    {
      "customerName": "Oral",
      "txnType": "Sales",
      "txnDate": "2021-12-28T21:30:01.501Z",
      "txnAmount": 2729,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363bfa", "amount": 406},
        {"invoiceNumber": "6688cc156711f70429363bfb", "amount": 486},
        {"invoiceNumber": "6688cc156711f70429363bfc", "amount": 353},
        {"invoiceNumber": "6688cc156711f70429363bfd", "amount": 439},
        {"invoiceNumber": "6688cc156711f70429363bfe", "amount": 407},
        {"invoiceNumber": "6688cc156711f70429363bff", "amount": 398},
        {"invoiceNumber": "6688cc156711f70429363c00", "amount": 228},
        {"invoiceNumber": "6688cc156711f70429363c01", "amount": 243},
        {"invoiceNumber": "6688cc156711f70429363c02", "amount": 473},
        {"invoiceNumber": "6688cc156711f70429363c03", "amount": 434}
      ]
    },
    {
      "customerName": "Jacinto",
      "txnType": "Sales",
      "txnDate": "2021-03-02T18:04:13.818Z",
      "txnAmount": 1591,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c04", "amount": 225},
        {"invoiceNumber": "6688cc156711f70429363c05", "amount": 433},
        {"invoiceNumber": "6688cc156711f70429363c06", "amount": 490},
        {"invoiceNumber": "6688cc156711f70429363c07", "amount": 367},
        {"invoiceNumber": "6688cc156711f70429363c08", "amount": 319},
        {"invoiceNumber": "6688cc156711f70429363c09", "amount": 307}
      ]
    },
    {
      "customerName": "Demarco",
      "txnType": "Purchase",
      "txnDate": "2023-12-05T21:03:31.110Z",
      "txnAmount": 2515,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c0a", "amount": 498},
        {"invoiceNumber": "6688cc156711f70429363c0b", "amount": 476},
        {"invoiceNumber": "6688cc156711f70429363c0c", "amount": 228},
        {"invoiceNumber": "6688cc156711f70429363c0d", "amount": 247},
        {"invoiceNumber": "6688cc156711f70429363c0e", "amount": 349},
        {"invoiceNumber": "6688cc156711f70429363c0f", "amount": 363},
        {"invoiceNumber": "6688cc156711f70429363c10", "amount": 264},
        {"invoiceNumber": "6688cc156711f70429363c11", "amount": 250},
        {"invoiceNumber": "6688cc156711f70429363c12", "amount": 460}
      ]
    },
    {
      "customerName": "Meda",
      "txnType": "Sales",
      "txnDate": "2020-11-16T00:45:53.980Z",
      "txnAmount": 1217,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c13", "amount": 340},
        {"invoiceNumber": "6688cc156711f70429363c14", "amount": 211},
        {"invoiceNumber": "6688cc156711f70429363c15", "amount": 250},
        {"invoiceNumber": "6688cc156711f70429363c16", "amount": 267},
        {"invoiceNumber": "6688cc156711f70429363c17", "amount": 300},
        {"invoiceNumber": "6688cc156711f70429363c18", "amount": 384}
      ]
    },
    {
      "customerName": "Alta",
      "txnType": "Purchase",
      "txnDate": "2021-05-16T08:11:11.173Z",
      "txnAmount": 4454,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c19", "amount": 334},
        {"invoiceNumber": "6688cc156711f70429363c1a", "amount": 262},
        {"invoiceNumber": "6688cc156711f70429363c1b", "amount": 443},
        {"invoiceNumber": "6688cc156711f70429363c1c", "amount": 499},
        {"invoiceNumber": "6688cc156711f70429363c1d", "amount": 418},
        {"invoiceNumber": "6688cc156711f70429363c1e", "amount": 421},
        {"invoiceNumber": "6688cc156711f70429363c1f", "amount": 200},
        {"invoiceNumber": "6688cc156711f70429363c20", "amount": 463}
      ]
    },
    {
      "customerName": "Eldridge",
      "txnType": "Purchase",
      "txnDate": "2020-01-26T19:58:03.620Z",
      "txnAmount": 1031,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c21", "amount": 229},
        {"invoiceNumber": "6688cc156711f70429363c22", "amount": 312},
        {"invoiceNumber": "6688cc156711f70429363c23", "amount": 282},
        {"invoiceNumber": "6688cc156711f70429363c24", "amount": 493},
        {"invoiceNumber": "6688cc156711f70429363c25", "amount": 221},
        {"invoiceNumber": "6688cc156711f70429363c26", "amount": 368},
        {"invoiceNumber": "6688cc156711f70429363c27", "amount": 228},
        {"invoiceNumber": "6688cc156711f70429363c28", "amount": 464}
      ]
    },
    {
      "customerName": "Kelton",
      "txnType": "Sales",
      "txnDate": "2020-12-14T05:04:58.821Z",
      "txnAmount": 3878,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c29", "amount": 388},
        {"invoiceNumber": "6688cc156711f70429363c2a", "amount": 484},
        {"invoiceNumber": "6688cc156711f70429363c2b", "amount": 265},
        {"invoiceNumber": "6688cc156711f70429363c2c", "amount": 317},
        {"invoiceNumber": "6688cc156711f70429363c2d", "amount": 289}
      ]
    },
    {
      "customerName": "Alberta",
      "txnType": "Purchase",
      "txnDate": "2021-12-14T21:16:55.559Z",
      "txnAmount": 2859,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c2e", "amount": 226},
        {"invoiceNumber": "6688cc156711f70429363c2f", "amount": 215},
        {"invoiceNumber": "6688cc156711f70429363c30", "amount": 438},
        {"invoiceNumber": "6688cc156711f70429363c31", "amount": 274},
        {"invoiceNumber": "6688cc156711f70429363c32", "amount": 242},
        {"invoiceNumber": "6688cc156711f70429363c33", "amount": 337},
        {"invoiceNumber": "6688cc156711f70429363c34", "amount": 498},
        {"invoiceNumber": "6688cc156711f70429363c35", "amount": 439},
        {"invoiceNumber": "6688cc156711f70429363c36", "amount": 382},
        {"invoiceNumber": "6688cc156711f70429363c37", "amount": 489}
      ]
    },
    {
      "customerName": "Nya",
      "txnType": "Sales",
      "txnDate": "2023-03-27T04:38:53.774Z",
      "txnAmount": 656,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c38", "amount": 371},
        {"invoiceNumber": "6688cc156711f70429363c39", "amount": 281},
        {"invoiceNumber": "6688cc156711f70429363c3a", "amount": 344},
        {"invoiceNumber": "6688cc156711f70429363c3b", "amount": 498},
        {"invoiceNumber": "6688cc156711f70429363c3c", "amount": 497},
        {"invoiceNumber": "6688cc156711f70429363c3d", "amount": 277},
        {"invoiceNumber": "6688cc156711f70429363c3e", "amount": 274}
      ]
    },
    {
      "customerName": "Ruthe",
      "txnType": "Sales",
      "txnDate": "2022-06-21T07:23:11.478Z",
      "txnAmount": 2292,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c3f", "amount": 364},
        {"invoiceNumber": "6688cc156711f70429363c40", "amount": 250},
        {"invoiceNumber": "6688cc156711f70429363c41", "amount": 237},
        {"invoiceNumber": "6688cc156711f70429363c42", "amount": 458},
        {"invoiceNumber": "6688cc156711f70429363c43", "amount": 481},
        {"invoiceNumber": "6688cc156711f70429363c44", "amount": 386},
        {"invoiceNumber": "6688cc156711f70429363c45", "amount": 228},
        {"invoiceNumber": "6688cc156711f70429363c46", "amount": 363}
      ]
    },
    {
      "customerName": "Glennie",
      "txnType": "Purchase",
      "txnDate": "2022-09-21T15:59:15.389Z",
      "txnAmount": 833,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c47", "amount": 408},
        {"invoiceNumber": "6688cc156711f70429363c48", "amount": 237},
        {"invoiceNumber": "6688cc156711f70429363c49", "amount": 300},
        {"invoiceNumber": "6688cc156711f70429363c4a", "amount": 449},
        {"invoiceNumber": "6688cc156711f70429363c4b", "amount": 326},
        {"invoiceNumber": "6688cc156711f70429363c4c", "amount": 377}
      ]
    },
    {
      "customerName": "Stephania",
      "txnType": "Sales",
      "txnDate": "2023-05-08T23:51:40.439Z",
      "txnAmount": 1956,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c4d", "amount": 485},
        {"invoiceNumber": "6688cc156711f70429363c4e", "amount": 352},
        {"invoiceNumber": "6688cc156711f70429363c4f", "amount": 428},
        {"invoiceNumber": "6688cc156711f70429363c50", "amount": 479},
        {"invoiceNumber": "6688cc156711f70429363c51", "amount": 232},
        {"invoiceNumber": "6688cc156711f70429363c52", "amount": 304},
        {"invoiceNumber": "6688cc156711f70429363c53", "amount": 265},
        {"invoiceNumber": "6688cc156711f70429363c54", "amount": 336},
        {"invoiceNumber": "6688cc156711f70429363c55", "amount": 340},
        {"invoiceNumber": "6688cc156711f70429363c56", "amount": 305}
      ]
    },
    {
      "customerName": "Wellington",
      "txnType": "Sales",
      "txnDate": "2023-08-06T04:28:19.612Z",
      "txnAmount": 2800,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c57", "amount": 363},
        {"invoiceNumber": "6688cc156711f70429363c58", "amount": 344},
        {"invoiceNumber": "6688cc156711f70429363c59", "amount": 483},
        {"invoiceNumber": "6688cc156711f70429363c5a", "amount": 458},
        {"invoiceNumber": "6688cc156711f70429363c5b", "amount": 237},
        {"invoiceNumber": "6688cc156711f70429363c5c", "amount": 230},
        {"invoiceNumber": "6688cc156711f70429363c5d", "amount": 424},
        {"invoiceNumber": "6688cc156711f70429363c5e", "amount": 467}
      ]
    },
    {
      "customerName": "Erwin",
      "txnType": "Purchase",
      "txnDate": "2023-12-02T20:29:14.129Z",
      "txnAmount": 878,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c5f", "amount": 404},
        {"invoiceNumber": "6688cc156711f70429363c60", "amount": 394},
        {"invoiceNumber": "6688cc156711f70429363c61", "amount": 306},
        {"invoiceNumber": "6688cc156711f70429363c62", "amount": 382},
        {"invoiceNumber": "6688cc156711f70429363c63", "amount": 399},
        {"invoiceNumber": "6688cc156711f70429363c64", "amount": 500},
        {"invoiceNumber": "6688cc156711f70429363c65", "amount": 291},
        {"invoiceNumber": "6688cc156711f70429363c66", "amount": 418},
        {"invoiceNumber": "6688cc156711f70429363c67", "amount": 273}
      ]
    },
    {
      "customerName": "Brook",
      "txnType": "Sales",
      "txnDate": "2021-12-27T02:33:34.371Z",
      "txnAmount": 2952,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c68", "amount": 355},
        {"invoiceNumber": "6688cc156711f70429363c69", "amount": 234},
        {"invoiceNumber": "6688cc156711f70429363c6a", "amount": 437},
        {"invoiceNumber": "6688cc156711f70429363c6b", "amount": 246},
        {"invoiceNumber": "6688cc156711f70429363c6c", "amount": 210},
        {"invoiceNumber": "6688cc156711f70429363c6d", "amount": 462}
      ]
    },
    {
      "customerName": "Orlo",
      "txnType": "Sales",
      "txnDate": "2021-01-28T23:13:39.521Z",
      "txnAmount": 4542,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c6e", "amount": 381},
        {"invoiceNumber": "6688cc156711f70429363c6f", "amount": 492},
        {"invoiceNumber": "6688cc156711f70429363c70", "amount": 405},
        {"invoiceNumber": "6688cc156711f70429363c71", "amount": 421},
        {"invoiceNumber": "6688cc156711f70429363c72", "amount": 481},
        {"invoiceNumber": "6688cc156711f70429363c73", "amount": 429},
        {"invoiceNumber": "6688cc156711f70429363c74", "amount": 300},
        {"invoiceNumber": "6688cc156711f70429363c75", "amount": 387}
      ]
    },
    {
      "customerName": "Kari",
      "txnType": "Sales",
      "txnDate": "2022-04-19T04:20:16.263Z",
      "txnAmount": 3214,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c76", "amount": 407},
        {"invoiceNumber": "6688cc156711f70429363c77", "amount": 443},
        {"invoiceNumber": "6688cc156711f70429363c78", "amount": 325},
        {"invoiceNumber": "6688cc156711f70429363c79", "amount": 483},
        {"invoiceNumber": "6688cc156711f70429363c7a", "amount": 266}
      ]
    },
    {
      "customerName": "Vilma",
      "txnType": "Purchase",
      "txnDate": "2020-07-23T23:36:18.223Z",
      "txnAmount": 2018,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c7b", "amount": 258},
        {"invoiceNumber": "6688cc156711f70429363c7c", "amount": 497},
        {"invoiceNumber": "6688cc156711f70429363c7d", "amount": 378},
        {"invoiceNumber": "6688cc156711f70429363c7e", "amount": 307},
        {"invoiceNumber": "6688cc156711f70429363c7f", "amount": 469},
        {"invoiceNumber": "6688cc156711f70429363c80", "amount": 342},
        {"invoiceNumber": "6688cc156711f70429363c81", "amount": 371},
        {"invoiceNumber": "6688cc156711f70429363c82", "amount": 492},
        {"invoiceNumber": "6688cc156711f70429363c83", "amount": 314}
      ]
    },
    {
      "customerName": "Mathias",
      "txnType": "Purchase",
      "txnDate": "2020-07-27T21:11:05.287Z",
      "txnAmount": 2549,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c84", "amount": 332},
        {"invoiceNumber": "6688cc156711f70429363c85", "amount": 419},
        {"invoiceNumber": "6688cc156711f70429363c86", "amount": 463},
        {"invoiceNumber": "6688cc156711f70429363c87", "amount": 373},
        {"invoiceNumber": "6688cc156711f70429363c88", "amount": 425},
        {"invoiceNumber": "6688cc156711f70429363c89", "amount": 444}
      ]
    },
    {
      "customerName": "Vance",
      "txnType": "Sales",
      "txnDate": "2020-12-02T18:13:59.525Z",
      "txnAmount": 2842,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c8a", "amount": 398},
        {"invoiceNumber": "6688cc156711f70429363c8b", "amount": 439},
        {"invoiceNumber": "6688cc156711f70429363c8c", "amount": 219},
        {"invoiceNumber": "6688cc156711f70429363c8d", "amount": 479},
        {"invoiceNumber": "6688cc156711f70429363c8e", "amount": 271},
        {"invoiceNumber": "6688cc156711f70429363c8f", "amount": 335},
        {"invoiceNumber": "6688cc156711f70429363c90", "amount": 304},
        {"invoiceNumber": "6688cc156711f70429363c91", "amount": 293},
        {"invoiceNumber": "6688cc156711f70429363c92", "amount": 427},
        {"invoiceNumber": "6688cc156711f70429363c93", "amount": 401}
      ]
    },
    {
      "customerName": "Stewart",
      "txnType": "Sales",
      "txnDate": "2023-12-07T08:57:02.608Z",
      "txnAmount": 3293,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c94", "amount": 259},
        {"invoiceNumber": "6688cc156711f70429363c95", "amount": 462},
        {"invoiceNumber": "6688cc156711f70429363c96", "amount": 426},
        {"invoiceNumber": "6688cc156711f70429363c97", "amount": 330},
        {"invoiceNumber": "6688cc156711f70429363c98", "amount": 394},
        {"invoiceNumber": "6688cc156711f70429363c99", "amount": 222}
      ]
    },
    {
      "customerName": "Josiah",
      "txnType": "Sales",
      "txnDate": "2020-04-28T09:22:01.421Z",
      "txnAmount": 4239,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c9a", "amount": 432},
        {"invoiceNumber": "6688cc156711f70429363c9b", "amount": 219},
        {"invoiceNumber": "6688cc156711f70429363c9c", "amount": 464},
        {"invoiceNumber": "6688cc156711f70429363c9d", "amount": 202},
        {"invoiceNumber": "6688cc156711f70429363c9e", "amount": 202}
      ]
    },
    {
      "customerName": "Fredrick",
      "txnType": "Purchase",
      "txnDate": "2023-05-30T10:35:48.567Z",
      "txnAmount": 960,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363c9f", "amount": 301},
        {"invoiceNumber": "6688cc156711f70429363ca0", "amount": 466},
        {"invoiceNumber": "6688cc156711f70429363ca1", "amount": 323},
        {"invoiceNumber": "6688cc156711f70429363ca2", "amount": 421},
        {"invoiceNumber": "6688cc156711f70429363ca3", "amount": 430},
        {"invoiceNumber": "6688cc156711f70429363ca4", "amount": 403}
      ]
    },
    {
      "customerName": "Casandra",
      "txnType": "Sales",
      "txnDate": "2021-08-13T16:38:25.629Z",
      "txnAmount": 1965,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363ca5", "amount": 373},
        {"invoiceNumber": "6688cc156711f70429363ca6", "amount": 433},
        {"invoiceNumber": "6688cc156711f70429363ca7", "amount": 352},
        {"invoiceNumber": "6688cc156711f70429363ca8", "amount": 493},
        {"invoiceNumber": "6688cc156711f70429363ca9", "amount": 330},
        {"invoiceNumber": "6688cc156711f70429363caa", "amount": 494},
        {"invoiceNumber": "6688cc156711f70429363cab", "amount": 378},
        {"invoiceNumber": "6688cc156711f70429363cac", "amount": 352},
        {"invoiceNumber": "6688cc156711f70429363cad", "amount": 295}
      ]
    },
    {
      "customerName": "Dalton",
      "txnType": "Sales",
      "txnDate": "2020-04-25T22:06:54.480Z",
      "txnAmount": 3475,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363cae", "amount": 215},
        {"invoiceNumber": "6688cc156711f70429363caf", "amount": 300},
        {"invoiceNumber": "6688cc156711f70429363cb0", "amount": 420},
        {"invoiceNumber": "6688cc156711f70429363cb1", "amount": 269},
        {"invoiceNumber": "6688cc156711f70429363cb2", "amount": 274},
        {"invoiceNumber": "6688cc156711f70429363cb3", "amount": 310},
        {"invoiceNumber": "6688cc156711f70429363cb4", "amount": 261},
        {"invoiceNumber": "6688cc156711f70429363cb5", "amount": 244},
        {"invoiceNumber": "6688cc156711f70429363cb6", "amount": 495}
      ]
    },
    {
      "customerName": "Lorine",
      "txnType": "Sales",
      "txnDate": "2022-03-30T21:10:41.508Z",
      "txnAmount": 4434,
      "txnMode": "Deposit",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363cb7", "amount": 282},
        {"invoiceNumber": "6688cc156711f70429363cb8", "amount": 255},
        {"invoiceNumber": "6688cc156711f70429363cb9", "amount": 438},
        {"invoiceNumber": "6688cc156711f70429363cba", "amount": 403},
        {"invoiceNumber": "6688cc156711f70429363cbb", "amount": 458}
      ]
    },
    {
      "customerName": "Araceli",
      "txnType": "Sales",
      "txnDate": "2021-12-20T08:52:45.423Z",
      "txnAmount": 1634,
      "txnMode": "Withdraw",
      "txnList": [
        {"invoiceNumber": "6688cc156711f70429363cbc", "amount": 415},
        {"invoiceNumber": "6688cc156711f70429363cbd", "amount": 331},
        {"invoiceNumber": "6688cc156711f70429363cbe", "amount": 318},
        {"invoiceNumber": "6688cc156711f70429363cbf", "amount": 428},
        {"invoiceNumber": "6688cc156711f70429363cc0", "amount": 356},
        {"invoiceNumber": "6688cc156711f70429363cc1", "amount": 297},
        {"invoiceNumber": "6688cc156711f70429363cc2", "amount": 281},
        {"invoiceNumber": "6688cc156711f70429363cc3", "amount": 232}
      ]
    }
  ],
};
