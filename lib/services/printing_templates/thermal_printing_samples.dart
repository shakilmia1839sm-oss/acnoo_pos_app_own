import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:flutter/services.dart';
import 'package:flutter_esc_pos_utils/flutter_esc_pos_utils.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:invoice_generator/invoice_generator.dart';

import '../../app/data/user_info/user_info_model.dart';
import '../api_services/api_const.dart';
import '../printing_templates/printerenum.dart';

class ThermalPrintingSamples {
  Future<List<int>> getTicket({
    required SalePurcahsePDFModel invoiceModel,
    required InvoicePrintSettingsModel settingsModel,
  }) async {
    List<int> bytes = [];
    CapabilityProfile profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm58, profile);
    // final ByteData data = await rootBundle.load('images/logo.png');
    // final Uint8List imageBytes = data.buffer.asUint8List();
    // final images.Image? imagez = decodeImage(imageBytes);
    // bytes += generator.image(imagez!);
    bytes +=
        generator.text(invoiceModel?.companyInfoPDFModel?.companyName ?? '',
            styles: const PosStyles(
              align: PosAlign.center,
              height: PosTextSize.size2,
              width: PosTextSize.size2,
            ),
            linesAfter: 1);

    bytes += generator.text(
        'Seller :${invoiceModel?.invoiceHeaderPDFModel?.soldBy ?? "N/A"}',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.text(
        invoiceModel?.companyInfoPDFModel?.companyName ?? '',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.text(
        'Tel: ${invoiceModel?.companyInfoPDFModel?.companyMobile ?? ''}',
        styles: const PosStyles(align: PosAlign.center),
        linesAfter: 1);
    bytes += generator.text(
        'Name: ${invoiceModel?.invoiceHeaderPDFModel?.customerName ?? 'Guest'}',
        styles: const PosStyles(align: PosAlign.left));
    bytes += generator.text(
        'mobile: ${invoiceModel?.invoiceHeaderPDFModel?.customerMobile ?? 'Not Provided'}',
        styles: const PosStyles(align: PosAlign.left));
    bytes += generator.text(
        'Invoice Number: ${invoiceModel?.invoiceHeaderPDFModel?.invoiceNo ?? 'Not Provided'}',
        styles: const PosStyles(align: PosAlign.left),
        linesAfter: 1);

    bytes += generator.row([
      PosColumn(
          text: 'Item',
          width: 5,
          styles: const PosStyles(align: PosAlign.left, bold: true)),
      PosColumn(
          text: 'Price',
          width: 2,
          styles: const PosStyles(align: PosAlign.center, bold: true)),
      PosColumn(
          text: 'Qty',
          width: 2,
          styles: const PosStyles(align: PosAlign.center, bold: true)),
      PosColumn(
          text: 'Total',
          width: 3,
          styles: const PosStyles(align: PosAlign.right, bold: true)),
    ]);
    bytes += generator.hr();
    List.generate(invoiceModel?.invoiceOverViewPDFModel?.items?.length ?? 0,
        (index) {
      return bytes += generator.row([
        PosColumn(
            text:
                invoiceModel?.invoiceOverViewPDFModel?.items?[index].itemName ??
                    'Not Defined',
            width: 5,
            styles: const PosStyles(
              align: PosAlign.left,
            )),
        PosColumn(
            text: invoiceModel?.invoiceOverViewPDFModel?.items?[index].unitPrice
                    .toString() ??
                'Not Defined',
            width: 2,
            styles: const PosStyles(
              align: PosAlign.center,
            )),
        PosColumn(
            text: invoiceModel?.invoiceOverViewPDFModel?.items?[index].quantity
                    .toString() ??
                'Not Defined',
            width: 2,
            styles: const PosStyles(align: PosAlign.center)),
        PosColumn(
            text:
                "${invoiceModel?.invoiceOverViewPDFModel?.items?[index].subtotalAmount ?? 0}",
            width: 3,
            styles: const PosStyles(align: PosAlign.right)),
      ]);
    });

    bytes += generator.hr();
    bytes += generator.row([
      PosColumn(
          text: 'Subtotal',
          width: 8,
          styles: const PosStyles(
            align: PosAlign.left,
          )),
      PosColumn(
          text:
              '${invoiceModel?.invoiceOverViewPDFModel?.invoiceSubtotal ?? 0}',
          width: 4,
          styles: const PosStyles(
            align: PosAlign.right,
          )),
    ]);
    bytes += generator.row([
      PosColumn(
          text: 'Vat/Gst',
          width: 8,
          styles: const PosStyles(
            align: PosAlign.left,
          )),
      PosColumn(
          text: '${invoiceModel?.invoiceOverViewPDFModel?.invoiceVat ?? 0}',
          width: 4,
          styles: const PosStyles(
            align: PosAlign.right,
          )),
    ]);
    bytes += generator.row([
      PosColumn(
          text: 'Discount',
          width: 8,
          styles: const PosStyles(
            align: PosAlign.left,
          )),
      PosColumn(
          text:
              '${invoiceModel?.invoiceOverViewPDFModel?.invoiceDiscount ?? 0}',
          width: 4,
          styles: const PosStyles(
            align: PosAlign.right,
          )),
    ]);
    bytes += generator.hr();
    bytes += generator.row([
      PosColumn(
          text: 'TOTAL',
          width: 8,
          styles: const PosStyles(align: PosAlign.left, bold: true)),
      PosColumn(
          text:
              "${invoiceModel?.invoiceOverViewPDFModel?.invoiceGrandTotal ?? 0.0}",
          width: 4,
          styles: const PosStyles(align: PosAlign.right, bold: true)),
    ]);

    // bytes += generator.hr(ch: '=', linesAfter: 1);
    // bytes += generator.hr();

    bytes += generator.row([
      PosColumn(
          text: 'Payment Type:',
          width: 8,
          styles: const PosStyles(
            align: PosAlign.left,
          )),
      PosColumn(
          text: invoiceModel?.invoiceHeaderPDFModel?.billType.toString() ??
              'Not Provided',
          width: 4,
          styles: const PosStyles(
            align: PosAlign.right,
          )),
    ]);
    bytes += generator.row([
      PosColumn(
          text: 'Payment Amount:',
          width: 8,
          styles: const PosStyles(
            align: PosAlign.left,
          )),
      PosColumn(
          text: '${invoiceModel?.invoiceOverViewPDFModel?.paidAmount ?? 0}',
          width: 4,
          styles: const PosStyles(
            align: PosAlign.right,
          )),
    ]);
    bytes += generator.row([
      PosColumn(
          text: 'Current Due amount:',
          width: 8,
          styles: const PosStyles(
            align: PosAlign.left,
          )),
      PosColumn(
          text:
              '${invoiceModel?.invoiceOverViewPDFModel?.currentDueAmount ?? 0}',
          width: 4,
          styles: const PosStyles(
            align: PosAlign.right,
          )),
    ]);
    bytes += generator.row([
      PosColumn(
          text: 'Prev Due Amount:',
          width: 8,
          styles: const PosStyles(
            align: PosAlign.left,
          )),
      PosColumn(
          text:
              "${invoiceModel?.invoiceOverViewPDFModel?.previousDueAmount ?? 0}",
          width: 4,
          styles: const PosStyles(
            align: PosAlign.right,
          )),
    ]);
    bytes += generator.hr(ch: '=', linesAfter: 1);

    // ticket.feed(2);
    bytes += generator.text('Thank you!',
        styles: const PosStyles(align: PosAlign.center, bold: true));

    bytes += generator.text(
        invoiceModel?.invoiceHeaderPDFModel?.date?.toString() ?? "N/A",
        styles: const PosStyles(align: PosAlign.center),
        linesAfter: 1);

    bytes += generator.text(
        settingsModel.printerSettings.normalPrinter.printFooterSettings.showCustomMessage
            ? "${settingsModel.printerSettings.normalPrinter.printFooterSettings.customMessagePDFModel?.messageTitle ?? ""}: ${settingsModel.printerSettings.normalPrinter.printFooterSettings.customMessagePDFModel?.customMessage ?? ""}"
            : "",
        styles: const PosStyles(align: PosAlign.center, bold: false),
        linesAfter: 1);

    bytes += generator.qrcode('https://maantechnology.com', size: QRSize.size4);
    bytes += generator.text('Developed By: Maan Technology',
        styles: const PosStyles(align: PosAlign.center), linesAfter: 1);
    bytes += generator.cut();
    return bytes;
  }

  String dottedLine = "--------------------------------";
  sample(
    BlueThermalPrinter bluetooth, {
    required SalePurcahsePDFModel invoiceModel,
    required InvoicePrintSettingsModel settingsModel,
    required UserInfo userInfo,
  }) async {
    //image max 300px X 300px

    ///image from File path
    // String filename = 'yourlogo.png';
    // ByteData bytesData = await rootBundle.load("assets/images/yourlogo.png");
    // String dir = (await getApplicationDocumentsDirectory()).path;
    // File file = await File('$dir/$filename').writeAsBytes(bytesData.buffer
    //     .asUint8List(bytesData.offsetInBytes, bytesData.lengthInBytes));
    //
    ///image from Asset
    ByteData bytesAsset =
        await rootBundle.load("assets/images/report_images/invoice.png");
    Uint8List imageBytesFromAsset = bytesAsset.buffer
        .asUint8List(bytesAsset.offsetInBytes, bytesAsset.lengthInBytes);
    Uint8List? imageBytesFromNetwork;

    ///image from Network
    if (userInfo.business?.image != null) {
      var response = await http.get(Uri.parse(
          AcnooAppApi().imageBaseUrl + (userInfo.business?.image ?? "")));
      Uint8List bytesNetwork = response.bodyBytes;
      imageBytesFromNetwork = bytesNetwork.buffer
          .asUint8List(bytesNetwork.offsetInBytes, bytesNetwork.lengthInBytes);
    }
    // ByteData bytesData = await rootBundle.load("assets/images/acnoo_assets/splash_logo.png");
    // imageBytesFromNetwork = bytesData.buffer
    //     .asUint8List(bytesData.offsetInBytes, bytesData.lengthInBytes);

    bluetooth.isConnected.then((isConnected) {
      if (isConnected == true) {
        bluetooth.printNewLine();
        if (imageBytesFromNetwork != null) {
          bluetooth.printImageBytes(imageBytesFromNetwork);
          bluetooth.printNewLine();
        }
        bluetooth.printCustom(
            invoiceModel.companyInfoPDFModel?.companyName ?? 'N/A',
            Size.boldLarge.val,
            Align.center.val);
        bluetooth.printNewLine();
        bluetooth.printCustom(
            "Mobile: ${invoiceModel.companyInfoPDFModel?.companyMobile ?? 'N/A'}",
            Size.medium.val,
            Align.center.val);
        bluetooth.printCustom(
            "Email: ${invoiceModel.companyInfoPDFModel?.companyEmail ?? 'N/A'}",
            Size.medium.val,
            Align.center.val);
        bluetooth.printNewLine();
        bluetooth.printCustom(dottedLine, Size.medium.val, Align.center.val);
        // bluetooth.printImage(file.path); //path of your image/logo
        // bluetooth.printNewLine();
        // bluetooth.printImageBytes(imageBytesFromAsset); //image from Asset
        // bluetooth.printNewLine();
        //image from Network
        bluetooth.printNewLine();
        bluetooth.printCustom('Invoice/Bill', Size.bold.val, Align.center.val);
        bluetooth.printNewLine();
        bluetooth.printLeftRight(
            "Invoice No:",
            invoiceModel.invoiceHeaderPDFModel?.invoiceNo ?? "",
            Size.medium.val);
        bluetooth.printLeftRight(
            "Date:",
            DateFormat("dd/mm/yyyy").format(
                invoiceModel.invoiceHeaderPDFModel?.date ?? DateTime.now()),
            Size.medium.val);
        bluetooth.printLeftRight(
            "Customer:",
            invoiceModel.invoiceHeaderPDFModel?.customerName ?? "",
            Size.medium.val);
        bluetooth.printLeftRight(
            "Mobile:",
            invoiceModel.invoiceHeaderPDFModel?.customerMobile ?? "",
            Size.medium.val);
        bluetooth.printLeftRight("Payment Type:", "Cash", Size.medium.val);
        bluetooth.printLeftRight("Sales By:",
            invoiceModel.invoiceHeaderPDFModel?.saleBy ?? "", Size.medium.val);
        bluetooth.printNewLine();
        bluetooth.printCustom(dottedLine, Size.medium.val, Align.center.val);
        bluetooth.printNewLine();
        bluetooth.print4Column("ITEM", "QTY", "PRICE", "AMOUNT", Size.bold.val,
            format: "%-15s %3s %5s %6s %n");
        List.generate(
            invoiceModel.invoiceOverViewPDFModel?.items?.length ?? 0,
            (index) => bluetooth.print4Column(
                (invoiceModel.invoiceOverViewPDFModel?.items?[index].itemName ??
                    ""),
                invoiceModel.invoiceOverViewPDFModel?.items?[index].quantity
                        .toString() ??
                    "",
                invoiceModel.invoiceOverViewPDFModel?.items?[index].unitPrice
                        .toString() ??
                    "",
                invoiceModel
                        .invoiceOverViewPDFModel?.items?[index].subtotalAmount
                        .toString() ??
                    "",
                Size.medium.val,
                format: "%-15s %3s %5s %6s %n"));
        // List.generate(invoiceModel.invoiceOverViewPDFModel?.items?.length ?? 0, (index) => bluetooth.printCustom(
        //    "${(invoiceModel.invoiceOverViewPDFModel?.items?[index].itemName ?? "").substring(0,18)} ${invoiceModel.invoiceOverViewPDFModel?.items?[index].quantity.toString() ?? ""} ${invoiceModel.invoiceOverViewPDFModel?.items?[index].unitPrice.toString() ?? ""}${invoiceModel.invoiceOverViewPDFModel?.items?[index].subtotalAmount.toString() ?? ""}", Size.medium.val, Align.left.val));

        bluetooth.printCustom(dottedLine, Size.medium.val, Align.center.val);
        bluetooth.printNewLine();
        bluetooth.printLeftRight(
            "Subtotal:",
            invoiceModel.invoiceOverViewPDFModel?.invoiceSubtotal.toString() ??
                "",
            Size.bold.val,
            format: "%-22s %8s %n");
        bluetooth.printLeftRight(
            "Discount:",
            invoiceModel.invoiceOverViewPDFModel?.invoiceDiscount.toString() ??
                "",
            Size.medium.val,
            format: "%-22s %8s %n");
        bluetooth.printLeftRight(
            "Added VAT:",
            invoiceModel.invoiceOverViewPDFModel?.invoiceVat.toString() ?? "",
            Size.medium.val,
            format: "%-22s %8s %n");
        bluetooth.printLeftRight(
            "Added Service Charges:",
            invoiceModel.invoiceOverViewPDFModel?.invoiceServiceCharge
                    .toString() ??
                "",
            Size.medium.val,
            format: "%-22s %8s %n");
        bluetooth.printCustom(dottedLine, Size.medium.val, Align.center.val);
        bluetooth.printNewLine();
        bluetooth.printLeftRight(
            "Total Amount:",
            invoiceModel.invoiceOverViewPDFModel?.invoiceGrandTotal
                    .toString() ??
                "",
            Size.bold.val,
            format: "%-22s %8s %n");
        bluetooth.printLeftRight(
            "Received Amount:",
            invoiceModel.invoiceOverViewPDFModel?.paidAmount.toString() ?? "",
            Size.medium.val,
            format: "%-22s %8s %n");
        bluetooth.printLeftRight(
            "Previous Due:",
            invoiceModel.invoiceOverViewPDFModel?.previousDueAmount
                    .toString() ??
                "",
            Size.medium.val,
            format: "%-22s %8s %n");
        bluetooth.printCustom(dottedLine, Size.medium.val, Align.center.val);
        bluetooth.printNewLine();
        bluetooth.printLeftRight(
            "Current Due Amount:",
            invoiceModel.invoiceOverViewPDFModel?.currentDueAmount.toString() ??
                "",
            Size.bold.val,
            format: "%-22s %8s %n");
        bluetooth.printNewLine();
        bluetooth.printCustom(
            "Thank You", Size.boldLarge.val, Align.center.val);
        bluetooth.printCustom(
            DateTime.now().toString(), Size.medium.val, Align.center.val);
        bluetooth.printNewLine();
        bluetooth.printCustom(
            "Note: Goods once sold will not be taken back or exchanged",
            Size.medium.val,
            Align.left.val);
        //
        // bluetooth.printLeftRight("LEFT", "RIGHT", Size.bold.val);
        // bluetooth.printLeftRight("LEFT", "RIGHT", Size.bold.val,
        //     format:
        //     "%-15s %15s %n"); //15 is number off character from left or right
        // bluetooth.printNewLine();
        // bluetooth.printLeftRight("LEFT", "RIGHT", Size.boldMedium.val);
        // bluetooth.printLeftRight("LEFT", "RIGHT", Size.boldLarge.val);
        // bluetooth.printLeftRight("LEFT", "RIGHT", Size.extraLarge.val);
        // bluetooth.printNewLine();
        // bluetooth.print3Column("Col1", "Col2", "Col3", Size.bold.val);
        // bluetooth.print3Column("Col1", "Col2", "Col3", Size.bold.val,
        //     format:
        //     "%-10s %10s %10s %n"); //10 is number off character from left center and right
        // bluetooth.printNewLine();
        // bluetooth.print4Column("Iphone\n15\npro\nmax\n128gb\nUSA", "Col2", "Col3", "Col4", Size.bold.val);
        // bluetooth.print4Column("Col1", "Col2", "Col3", "Col4", Size.bold.val,
        //     format: "%-8s %7s %7s %7s %n");
        // bluetooth.printNewLine();
        // bluetooth.printCustom("čĆžŽšŠ-H-ščđ", Size.bold.val, Align.center.val,
        //     charset: "windows-1250");
        // bluetooth.printLeftRight("Številka:", "18000001", Size.bold.val,
        //     charset: "windows-1250");
        // bluetooth.printCustom("Body left", Size.bold.val, Align.left.val);
        // bluetooth.printCustom("Body right", Size.medium.val, Align.right.val);
        // bluetooth.printNewLine();
        // bluetooth.printCustom("Thank You", Size.bold.val, Align.center.val);
        bluetooth.printNewLine();
        bluetooth.printQRcode("https://acnoo.com", 200, 200, Align.center.val);
        bluetooth.printCustom(
            "Developed by acnoo.com", Size.medium.val, Align.center.val);
        bluetooth.printNewLine();
        bluetooth
            .paperCut(); //some printer not supported (sometime making image not centered)
        //bluetooth.drawerPin2(); // or you can use bluetooth.drawerPin5();
      }
    });
  }
}
