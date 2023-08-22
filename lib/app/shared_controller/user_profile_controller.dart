import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AcnooUserProfileController extends GetxController {
  RxList<String> businessCategories = <String>[
    "Mobile app development",
    "Web development",
    "UI/UX design",
    "Software consulting",
    "Cloud computing",
    "E-commerce solutions",
    "Payment processing",
    "Marketing automation",
    "Customer relationship management",
    "Supply chain management",
    "Business intelligence",
    "Data visualization",
    "Big data analytics",
    "Artificial intelligence",
    "Machine learning",
    "Cybersecurity services",
    "IT infrastructure management",
    "Network administration",
    "Disaster recovery",
    "Cloud migration",
    "Social media marketing",
    "Search engine optimization",
    "Content creation",
    "Email marketing",
    "Influencer marketing"
  ].obs;
  RxList<String> languages = [
    "English",
    "Spanish",
    "French",
    "German",
    "Italian",
    "Chinese",
    "Japanese",
    "Arabic",
    "Russian",
    "Portuguese"
  ].obs;

  final box = GetStorage();
}
