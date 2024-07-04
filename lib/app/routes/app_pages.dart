import 'package:get/get.dart';

import '../modules/authentication/congratulation/bindings/congratulation_binding.dart';
import '../modules/authentication/congratulation/views/congratulation_view.dart';
import '../modules/authentication/forgot_password/bindings/forgot_password_binding.dart';
import '../modules/authentication/forgot_password/views/forgot_password_new_view.dart';
import '../modules/authentication/login/bindings/login_binding.dart';
import '../modules/authentication/login/views/login_view.dart';
import '../modules/authentication/new_password/bindings/new_password_binding.dart';
import '../modules/authentication/new_password/views/new_password_new_view.dart';
import '../modules/authentication/onboard/bindings/onboard_binding.dart';
import '../modules/authentication/onboard/views/onboard_view.dart';
import '../modules/authentication/otp_verification/bindings/otp_verification_binding.dart';
import '../modules/authentication/otp_verification/views/otp_verification_view.dart';
import '../modules/authentication/owner_login/bindings/owner_login_binding.dart';
import '../modules/authentication/owner_login/views/owner_login_view.dart';
import '../modules/authentication/profile_setup/bindings/profile_setup_binding.dart';
import '../modules/authentication/profile_setup/views/profile_setup_new_view.dart';
import '../modules/authentication/register/bindings/register_binding.dart';
import '../modules/authentication/register/views/register_view.dart';
import '../modules/authentication/signup_with_email/bindings/signup_with_email_binding.dart';
import '../modules/authentication/signup_with_email/views/signup_with_email_view.dart';
import '../modules/authentication/signup_with_phone/bindings/signup_with_phone_binding.dart';
import '../modules/authentication/signup_with_phone/views/signup_with_phone_view.dart';
import '../modules/authentication/splash/bindings/splash_binding.dart';
import '../modules/authentication/splash/views/splash_view.dart';
import '../modules/authentication/welcome/bindings/welcome_binding.dart';
import '../modules/authentication/welcome/views/welcome_new_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/modules/home_screen/bindings/home_screen_binding.dart';
import '../modules/home/modules/home_screen/views/home_screen_view.dart';
import '../modules/home/modules/online_store/bindings/online_store_binding.dart';
import '../modules/home/modules/online_store/views/online_store_view.dart';
import '../modules/home/modules/reports/bindings/reports_binding.dart';
import '../modules/home/modules/reports/views/reports_view.dart';
import '../modules/home/modules/user_settings/bindings/user_settings_binding.dart';
import '../modules/home/modules/user_settings/views/user_settings_view.dart';
import '../modules/home/views/home_view.dart';
import '../modules/online_store/add_new_store/bindings/add_new_store_binding.dart';
import '../modules/online_store/add_new_store/views/add_new_store_view.dart';
import '../modules/online_store/all_online_store_item/bindings/all_online_store_item_binding.dart';
import '../modules/online_store/all_online_store_item/views/all_online_store_item_view.dart';
import '../modules/online_store/manage_store_order/bindings/manage_store_order_binding.dart';
import '../modules/online_store/manage_store_order/views/manage_store_order_view.dart';
import '../modules/order_details/bindings/order_details_binding.dart';
import '../modules/order_details/views/order_details_view.dart';
import '../modules/quick_access/due/due_collection/bindings/due_collection_binding.dart';
import '../modules/quick_access/due/due_collection/views/due_collection_view.dart';
import '../modules/quick_access/due/due_list/bindings/due_list_binding.dart';
import '../modules/quick_access/due/due_list/views/due_list_view.dart';
import '../modules/quick_access/expense_list/bindings/expense_list_binding.dart';
import '../modules/quick_access/expense_list/modules/create_expense/bindings/create_expense_binding.dart';
import '../modules/quick_access/expense_list/modules/create_expense/views/create_expense_view.dart';
import '../modules/quick_access/expense_list/modules/create_expense_category/bindings/create_expense_category_binding.dart';
import '../modules/quick_access/expense_list/modules/create_expense_category/views/create_expense_category_view.dart';
import '../modules/quick_access/expense_list/views/expense_list_view.dart';
import '../modules/quick_access/income_list/bindings/income_list_binding.dart';
import '../modules/quick_access/income_list/modules/create_income/bindings/create_income_binding.dart';
import '../modules/quick_access/income_list/modules/create_income/views/create_income_view.dart';
import '../modules/quick_access/income_list/modules/create_income_category/bindings/create_income_category_binding.dart';
import '../modules/quick_access/income_list/modules/create_income_category/views/create_income_category_view.dart';
import '../modules/quick_access/income_list/views/income_list_view.dart';
import '../modules/quick_access/ledger/ledger_details/bindings/ledger_details_binding.dart';
import '../modules/quick_access/ledger/ledger_details/views/ledger_details_view.dart';
import '../modules/quick_access/ledger/ledger_list/bindings/ledger_list_binding.dart';
import '../modules/quick_access/ledger/ledger_list/views/ledger_list_view.dart';
import '../modules/quick_access/loan/loan_collection/bindings/loan_collection_binding.dart';
import '../modules/quick_access/loan/loan_collection/views/loan_collection_view.dart';
import '../modules/quick_access/loan/loan_details/bindings/loan_details_binding.dart';
import '../modules/quick_access/loan/loan_details/views/loan_details_view.dart';
import '../modules/quick_access/loan/loan_list/bindings/loan_list_binding.dart';
import '../modules/quick_access/loan/loan_list/views/loan_list_view.dart';
import '../modules/quick_access/loss_profits/loss_profit/bindings/loss_profit_binding.dart';
import '../modules/quick_access/loss_profits/loss_profit/views/loss_profit_view.dart';
import '../modules/quick_access/loss_profits/loss_profit_info/bindings/loss_profit_info_binding.dart';
import '../modules/quick_access/loss_profits/loss_profit_info/views/loss_profit_info_view.dart';
import '../modules/quick_access/parties/add_parties/bindings/add_parties_binding.dart';
import '../modules/quick_access/parties/add_parties/views/add_parties_view.dart';
import '../modules/quick_access/parties/parties_list/bindings/parties_list_binding.dart';
import '../modules/quick_access/parties/parties_list/views/parties_list_view.dart';
import '../modules/quick_access/parties/party_details/bindings/party_details_binding.dart';
import '../modules/quick_access/parties/party_details/views/party_details_view.dart';
import '../modules/quick_access/product/add_new_product/bindings/add_new_product_binding.dart';
import '../modules/quick_access/product/add_new_product/views/add_new_product_new_view.dart';
import '../modules/quick_access/product/add_product_variation/bindings/add_product_variation_binding.dart';
import '../modules/quick_access/product/add_product_variation/views/add_product_variation_view.dart';
import '../modules/quick_access/product/brand_list/bindings/brand_list_binding.dart';
import '../modules/quick_access/product/brand_list/modules/add_brand/bindings/add_brand_binding.dart';
import '../modules/quick_access/product/brand_list/modules/add_brand/views/add_brand_view.dart';
import '../modules/quick_access/product/brand_list/views/brand_list_view.dart';
import '../modules/quick_access/product/category_list/bindings/category_list_binding.dart';
import '../modules/quick_access/product/category_list/modules/add_category/bindings/add_category_binding.dart';
import '../modules/quick_access/product/category_list/modules/add_category/views/add_category_view.dart';
import '../modules/quick_access/product/category_list/views/category_list_view.dart';
import '../modules/quick_access/product/product_brand_model_list/bindings/product_brand_model_list_binding.dart';
import '../modules/quick_access/product/product_brand_model_list/modules/add_product_brand_model/bindings/add_product_brand_model_binding.dart';
import '../modules/quick_access/product/product_brand_model_list/modules/add_product_brand_model/views/add_product_brand_model_view.dart';
import '../modules/quick_access/product/product_brand_model_list/views/product_brand_model_list_view.dart';
import '../modules/quick_access/product/product_capacity_list/bindings/product_capacity_list_binding.dart';
import '../modules/quick_access/product/product_capacity_list/modules/add_product_capacity/bindings/add_product_capacity_binding.dart';
import '../modules/quick_access/product/product_capacity_list/modules/add_product_capacity/views/add_product_capacity_view.dart';
import '../modules/quick_access/product/product_capacity_list/views/product_capacity_list_view.dart';
import '../modules/quick_access/product/product_color_list/bindings/product_color_list_binding.dart';
import '../modules/quick_access/product/product_color_list/modules/add_new_product_color/bindings/add_new_product_color_binding.dart';
import '../modules/quick_access/product/product_color_list/modules/add_new_product_color/views/add_new_product_color_view.dart';
import '../modules/quick_access/product/product_color_list/views/product_color_list_view.dart';
import '../modules/quick_access/product/product_details/bindings/product_details_binding.dart';
import '../modules/quick_access/product/product_details/views/product_details_view.dart';
import '../modules/quick_access/product/product_list/bindings/product_list_binding.dart';
import '../modules/quick_access/product/product_list/views/product_list_view.dart';
import '../modules/quick_access/product/product_size_list/bindings/product_size_list_binding.dart';
import '../modules/quick_access/product/product_size_list/modules/add_new_product_size/bindings/add_new_product_size_binding.dart';
import '../modules/quick_access/product/product_size_list/modules/add_new_product_size/views/add_new_product_size_view.dart';
import '../modules/quick_access/product/product_size_list/views/product_size_list_view.dart';
import '../modules/quick_access/product/product_type_list/bindings/product_type_list_binding.dart';
import '../modules/quick_access/product/product_type_list/modules/add_product_type/bindings/add_product_type_binding.dart';
import '../modules/quick_access/product/product_type_list/modules/add_product_type/views/add_product_type_view.dart';
import '../modules/quick_access/product/product_type_list/views/product_type_list_view.dart';
import '../modules/quick_access/product/product_warranty_list/bindings/product_warranty_list_binding.dart';
import '../modules/quick_access/product/product_warranty_list/modules/add_product_warranty/bindings/add_product_warranty_binding.dart';
import '../modules/quick_access/product/product_warranty_list/modules/add_product_warranty/views/add_product_warranty_view.dart';
import '../modules/quick_access/product/product_warranty_list/views/product_warranty_list_view.dart';
import '../modules/quick_access/product/product_weight_list/bindings/product_weight_list_binding.dart';
import '../modules/quick_access/product/product_weight_list/modules/add_product_weight/bindings/add_product_weight_binding.dart';
import '../modules/quick_access/product/product_weight_list/modules/add_product_weight/views/add_product_weight_view.dart';
import '../modules/quick_access/product/product_weight_list/views/product_weight_list_view.dart';
import '../modules/quick_access/product/stock_transfer/bindings/stock_transfer_binding.dart';
import '../modules/quick_access/product/stock_transfer/views/stock_transfer_view.dart';
import '../modules/quick_access/product/unit_list/bindings/unit_list_binding.dart';
import '../modules/quick_access/product/unit_list/modules/add_unit/bindings/add_unit_binding.dart';
import '../modules/quick_access/product/unit_list/modules/add_unit/views/add_unit_view.dart';
import '../modules/quick_access/product/unit_list/views/unit_list_view.dart';
import '../modules/quick_access/product/warehouse_list/bindings/warehouse_list_binding.dart';
import '../modules/quick_access/product/warehouse_list/modules/add_warehouse/bindings/add_warehouse_binding.dart';
import '../modules/quick_access/product/warehouse_list/modules/add_warehouse/views/add_warehouse_view.dart';
import '../modules/quick_access/product/warehouse_list/modules/warehouse_details/bindings/warehouse_details_binding.dart';
import '../modules/quick_access/product/warehouse_list/modules/warehouse_details/views/warehouse_details_view.dart';
import '../modules/quick_access/product/warehouse_list/views/warehouse_list_view.dart';
import '../modules/quick_access/product_warranty/bindings/product_warranty_binding.dart';
import '../modules/quick_access/product_warranty/views/product_warranty_view.dart';
import '../modules/quick_access/purchase/add_purchase/bindings/add_purchase_binding.dart';
import '../modules/quick_access/purchase/add_purchase/views/add_purchase_view.dart';
import '../modules/quick_access/purchase/purchase_list/bindings/purchase_list_binding.dart';
import '../modules/quick_access/purchase/purchase_list/views/purchase_list_view.dart';
import '../modules/quick_access/return/add_purchase_return/bindings/add_purchase_return_binding.dart';
import '../modules/quick_access/return/add_purchase_return/views/add_purchase_return_view.dart';
import '../modules/quick_access/return/add_sale_return/bindings/add_sale_return_binding.dart';
import '../modules/quick_access/return/add_sale_return/views/add_sale_return_view.dart';
import '../modules/quick_access/return/return_list/bindings/return_list_binding.dart';
import '../modules/quick_access/return/return_list/views/return_list_view.dart';
import '../modules/quick_access/sales/add_items/bindings/add_items_binding.dart';
import '../modules/quick_access/sales/add_items/views/add_items_view.dart';
import '../modules/quick_access/sales/add_sales/bindings/add_sales_binding.dart';
import '../modules/quick_access/sales/add_sales/views/add_sales_view.dart';
import '../modules/quick_access/sales/received_loan/bindings/received_loan_binding.dart';
import '../modules/quick_access/sales/received_loan/views/received_loan_view.dart';
import '../modules/quick_access/sales/sales_list/bindings/sales_list_binding.dart';
import '../modules/quick_access/sales/sales_list/views/sales_list_view.dart';
import '../modules/quick_access/send_sms/bindings/send_sms_binding.dart';
import '../modules/quick_access/send_sms/modules/buy_sms/bindings/buy_sms_binding.dart';
import '../modules/quick_access/send_sms/modules/buy_sms/views/buy_sms_view.dart';
import '../modules/quick_access/send_sms/modules/confirm_payment/bindings/confirm_payment_binding.dart';
import '../modules/quick_access/send_sms/modules/confirm_payment/views/confirm_payment_view.dart';
import '../modules/quick_access/send_sms/modules/id_verification/bindings/id_verification_binding.dart';
import '../modules/quick_access/send_sms/modules/id_verification/views/id_verification_view.dart';
import '../modules/quick_access/send_sms/modules/review_id_info/bindings/review_id_info_binding.dart';
import '../modules/quick_access/send_sms/modules/review_id_info/views/review_id_info_view.dart';
import '../modules/quick_access/send_sms/modules/scan_id/bindings/scan_id_binding.dart';
import '../modules/quick_access/send_sms/modules/scan_id/views/scan_id_view.dart';
import '../modules/quick_access/send_sms/modules/sms_history/bindings/sms_history_binding.dart';
import '../modules/quick_access/send_sms/modules/sms_history/views/sms_history_view.dart';
import '../modules/quick_access/send_sms/views/send_sms_view.dart';
import '../modules/quick_access/stock/stock_list/bindings/stock_list_binding.dart';
import '../modules/quick_access/stock/stock_list/views/stock_list_view.dart';
import '../modules/quick_access/topup/add_balance/bindings/add_balance_binding.dart';
import '../modules/quick_access/topup/add_balance/views/add_balance_view.dart';
import '../modules/quick_access/topup/confirm_topup/bindings/confirm_topup_binding.dart';
import '../modules/quick_access/topup/confirm_topup/views/confirm_topup_view.dart';
import '../modules/quick_access/topup/topup/bindings/topup_binding.dart';
import '../modules/quick_access/topup/topup/views/topup_view.dart';
import '../modules/quick_access/topup/topup_amount/bindings/topup_amount_binding.dart';
import '../modules/quick_access/topup/topup_amount/views/topup_amount_view.dart';
import '../modules/quick_access/topup/topup_loading/bindings/topup_loading_binding.dart';
import '../modules/quick_access/topup/topup_loading/views/topup_loading_view.dart';
import '../modules/quick_access/topup/topup_status/bindings/topup_status_binding.dart';
import '../modules/quick_access/topup/topup_status/views/topup_status_view.dart';
import '../modules/quick_access/topup/topup_type/bindings/topup_type_binding.dart';
import '../modules/quick_access/topup/topup_type/views/topup_type_view.dart';
import '../modules/reports/all_parties_report/bindings/all_parties_report_binding.dart';
import '../modules/reports/all_parties_report/views/all_parties_report_view.dart';
import '../modules/reports/all_transactions_report/bindings/all_transactions_report_binding.dart';
import '../modules/reports/all_transactions_report/views/all_transactions_report_view.dart';
import '../modules/reports/cash_transaction_report/bindings/cash_transaction_report_binding.dart';
import '../modules/reports/cash_transaction_report/views/cash_transaction_report_view.dart';
import '../modules/reports/daily_collection_report/bindings/daily_collection_report_binding.dart';
import '../modules/reports/daily_collection_report/views/daily_collection_report_view.dart';
import '../modules/reports/due_report/due_collection_report/bindings/due_collection_report_binding.dart';
import '../modules/reports/due_report/due_collection_report/views/due_collection_report_view.dart';
import '../modules/reports/due_report/due_list_report/bindings/due_list_report_binding.dart';
import '../modules/reports/due_report/due_list_report/views/due_list_report_view.dart';
import '../modules/reports/expense_category_report/bindings/expense_category_report_binding.dart';
import '../modules/reports/expense_category_report/views/expense_category_report_view.dart';
import '../modules/reports/expense_report/bindings/expense_report_binding.dart';
import '../modules/reports/expense_report/views/expense_report_view.dart';
import '../modules/reports/income_category_report/bindings/income_category_report_binding.dart';
import '../modules/reports/income_category_report/views/income_category_report_view.dart';
import '../modules/reports/income_report/bindings/income_report_binding.dart';
import '../modules/reports/income_report/views/income_report_view.dart';
import '../modules/reports/item_detail_report/bindings/item_detail_report_binding.dart';
import '../modules/reports/item_detail_report/views/item_detail_report_view.dart';
import '../modules/reports/item_wise_discount_report/bindings/item_wise_discount_report_binding.dart';
import '../modules/reports/item_wise_discount_report/views/item_wise_discount_report_view.dart';
import '../modules/reports/loan_statement_report/bindings/loan_statement_report_binding.dart';
import '../modules/reports/loan_statement_report/views/loan_statement_report_view.dart';
import '../modules/reports/loss_profit_report/bindings/loss_profit_report_binding.dart';
import '../modules/reports/loss_profit_report/views/loss_profit_report_view.dart';
import '../modules/reports/party_statement_report/bindings/party_statement_report_binding.dart';
import '../modules/reports/party_statement_report/views/party_statement_report_view.dart';
import '../modules/reports/purchase_report/bindings/purchase_report_binding.dart';
import '../modules/reports/purchase_report/views/purchase_report_view.dart';
import '../modules/reports/return_purchase_report/bindings/return_purchase_report_binding.dart';
import '../modules/reports/return_purchase_report/views/return_purchase_report_view.dart';
import '../modules/reports/return_sales_report/bindings/return_sales_report_binding.dart';
import '../modules/reports/return_sales_report/views/return_sales_report_view.dart';
import '../modules/reports/sales_report/bindings/sales_report_binding.dart';
import '../modules/reports/sales_report/views/sales_report_view.dart';
import '../modules/user_settings/about_us/bindings/about_us_binding.dart';
import '../modules/user_settings/about_us/views/about_us_view.dart';
import '../modules/user_settings/add_new_feedback/bindings/add_new_feedback_binding.dart';
import '../modules/user_settings/add_new_feedback/views/add_new_feedback_view.dart';
import '../modules/user_settings/dashboard/bindings/dashboard_binding.dart';
import '../modules/user_settings/dashboard/views/dashboard_view.dart';
import '../modules/user_settings/employee_management/bindings/employee_management_binding.dart';
import '../modules/user_settings/employee_management/modules/add_designation/bindings/add_designation_binding.dart';
import '../modules/user_settings/employee_management/modules/add_designation/views/add_designation_view.dart';
import '../modules/user_settings/employee_management/modules/add_employee/bindings/add_employee_binding.dart';
import '../modules/user_settings/employee_management/modules/add_employee/views/add_employee_view.dart';
import '../modules/user_settings/employee_management/modules/view_employee_details/bindings/view_employee_details_binding.dart';
import '../modules/user_settings/employee_management/modules/view_employee_details/views/view_employee_details_view.dart';
import '../modules/user_settings/employee_management/views/employee_management_view.dart';
import '../modules/user_settings/feedback_list/bindings/feedback_list_binding.dart';
import '../modules/user_settings/feedback_list/views/feedback_list_view.dart';
import '../modules/user_settings/invoice_prefix/bindings/invoice_prefix_binding.dart';
import '../modules/user_settings/invoice_prefix/views/invoice_prefix_view.dart';
import '../modules/user_settings/invoice_printing/invoice_print_setting/bindings/invoice_print_setting_binding.dart';
import '../modules/user_settings/invoice_printing/invoice_print_setting/views/invoice_print_setting_view.dart';
import '../modules/user_settings/invoice_printing/print_invoice/bindings/print_invoice_binding.dart';
import '../modules/user_settings/invoice_printing/print_invoice/views/print_invoice_view.dart';
import '../modules/user_settings/invoice_printing/set_default_devices/bindings/set_default_devices_binding.dart';
import '../modules/user_settings/invoice_printing/set_default_devices/views/set_default_devices_view.dart';
import '../modules/user_settings/packages/subscription/bindings/subscription_binding.dart';
import '../modules/user_settings/packages/subscription/views/subscription_view.dart';
import '../modules/user_settings/packages/your_package/bindings/your_package_binding.dart';
import '../modules/user_settings/packages/your_package/views/your_package_view.dart';
import '../modules/user_settings/profile/edit_profile/bindings/edit_profile_binding.dart';
import '../modules/user_settings/profile/edit_profile/views/edit_profile_new_view.dart';
import '../modules/user_settings/profile/my_profile/bindings/my_profile_binding.dart';
import '../modules/user_settings/profile/my_profile/views/my_profile_new_view.dart';
import '../modules/user_settings/settings/bindings/settings_binding.dart';
import '../modules/user_settings/settings/modules/add_bank_account/bindings/add_bank_account_binding.dart';
import '../modules/user_settings/settings/modules/add_bank_account/views/add_bank_account_view.dart';
import '../modules/user_settings/settings/modules/bank_accounts/bindings/bank_accounts_binding.dart';
import '../modules/user_settings/settings/modules/bank_accounts/views/bank_accounts_view.dart';
import '../modules/user_settings/settings/modules/languages/bindings/languages_binding.dart';
import '../modules/user_settings/settings/modules/languages/views/languages_view.dart';
import '../modules/user_settings/settings/modules/notification/bindings/notification_binding.dart';
import '../modules/user_settings/settings/modules/notification/views/notification_view.dart';
import '../modules/user_settings/settings/views/settings_view.dart';
import '../modules/user_settings/support_helpdesk/bindings/support_helpdesk_binding.dart';
import '../modules/user_settings/support_helpdesk/views/support_helpdesk_view.dart';
import '../modules/user_settings/terms_conditions/bindings/terms_conditions_binding.dart';
import '../modules/user_settings/terms_conditions/views/terms_conditions_view.dart';

// Previous SplashView

// Previous WelcomeView
// import '../modules/authentication/welcome/views/welcome_view.dart';

// Previous ProfileSetupView
// import '../modules/authentication/profile_setup/views/profile_setup_view.dart';

// Previous ForgotPsswordView
// import '../modules/authentication/forgot_password/views/forgot_password_view.dart';

// Previous NewPasswordView
// import '../modules/authentication/new_password/views/new_password_view.dart';

// Previous AddNewProductView
// import '../modules/quick_access/product/add_new_product/views/add_new_product_view.dart';

// Previous MyProfileView
//import '../modules/user_settings/profile/my_profile/views/my_profile_view.dart';

// Previous EditProfileView
// import '../modules/user_settings/profile/edit_profile/views/edit_profile_view.dart';

// import '../modules/authentication/splash/views/splash_new_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      bindings: [
        HomeBinding(),
        HomeScreenBinding(),
        // SalesListBinding(),
        DashboardBinding(),
        ReportsBinding(),
        OnlineStoreBinding(),
        UserSettingsBinding(),
      ],
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      // Splash Page updated
      // page: () => const SplashNewView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.ONBOARD,
      page: () => const OnboardView(),
      binding: OnboardBinding(),
    ),
    GetPage(
      name: _Paths.WELCOME,
      // page: () => const WelcomeView(),
      page: () => const WelcomeNewView(),
      binding: WelcomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_SETUP,
      page: () => const ProfileSetupNewView(),
      binding: ProfileSetupBinding(),
    ),
    GetPage(
      name: _Paths.CONGRATULATION,
      page: () => const CongratulationView(),
      binding: CongratulationBinding(),
    ),
    GetPage(
      name: _Paths.SUBSCRIPTION,
      page: () => const SubscriptionView(),
      binding: SubscriptionBinding(),
    ),
    GetPage(
      name: _Paths.HOME_SCREEN,
      page: () => const HomeScreenView(),
      binding: HomeScreenBinding(),
    ),
    GetPage(
      name: _Paths.SALES_LIST,
      page: () => const SalesListView(),
      binding: SalesListBinding(),
    ),
    GetPage(
      name: _Paths.REPORTS,
      page: () => const ReportsView(),
      binding: ReportsBinding(),
    ),
    GetPage(
      name: _Paths.ONLINE_STORE,
      page: () => const OnlineStoreView(),
      binding: OnlineStoreBinding(),
    ),
    GetPage(
      name: _Paths.USER_SETTINGS,
      page: () => const UserSettingsView(),
      binding: UserSettingsBinding(),
    ),
    GetPage(
      name: _Paths.ADD_SALES,
      page: () => const AddSalesView(),
      binding: AddSalesBinding(),
    ),
    GetPage(
      name: _Paths.PARTIES_LIST,
      page: () => const PartiesListView(),
      binding: PartiesListBinding(),
    ),
    GetPage(
      name: _Paths.PARTY_DETAILS,
      page: () => const PartyDetailsView(),
      binding: PartyDetailsBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PARTIES,
      page: () => const AddPartiesView(),
      binding: AddPartiesBinding(),
    ),
    GetPage(
      name: _Paths.LEDGER_LIST,
      page: () => const LedgerListView(),
      binding: LedgerListBinding(),
    ),
    GetPage(
      name: _Paths.LEDGER_DETAILS,
      page: () => const LedgerDetailsView(),
      binding: LedgerDetailsBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_LIST,
      page: () => const ProductListView(),
      binding: ProductListBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_DETAILS,
      page: () => const ProductDetailsView(),
      binding: ProductDetailsBinding(),
    ),
    GetPage(
      name: _Paths.ADD_NEW_PRODUCT,
      page: () => const AddNewProductNewView(),
      binding: AddNewProductBinding(),
    ),
    GetPage(
      name: _Paths.ADD_ITEMS,
      page: () => const AddItemsView(),
      binding: AddItemsBinding(),
    ),
    GetPage(
      name: _Paths.CATEGORY_LIST,
      page: () => const CategoryListView(),
      binding: CategoryListBinding(),
    ),
    GetPage(
      name: _Paths.BRAND_LIST,
      page: () => const BrandListView(),
      binding: BrandListBinding(),
    ),
    GetPage(
      name: _Paths.UNIT_LIST,
      page: () => const UnitListView(),
      binding: UnitListBinding(),
    ),
    GetPage(
      name: _Paths.ADD_CATEGORY,
      page: () => const AddCategoryView(),
      binding: AddCategoryBinding(),
    ),
    GetPage(
      name: _Paths.ADD_BRAND,
      page: () => const AddBrandView(),
      binding: AddBrandBinding(),
    ),
    GetPage(
      name: _Paths.ADD_UNIT,
      page: () => const AddUnitView(),
      binding: AddUnitBinding(),
    ),
    GetPage(
      name: _Paths.RECEIVED_LOAN,
      page: () => const ReceivedLoanView(),
      binding: ReceivedLoanBinding(),
    ),
    GetPage(
      name: _Paths.PURCHASE_LIST,
      page: () => const PurchaseListView(),
      binding: PurchaseListBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PURCHASE,
      page: () => const AddPurchaseView(),
      binding: AddPurchaseBinding(),
    ),
    GetPage(
      name: _Paths.DUE_LIST,
      page: () => const DueListView(),
      binding: DueListBinding(),
    ),
    GetPage(
      name: _Paths.DUE_COLLECTION,
      page: () => const DueCollectionView(),
      binding: DueCollectionBinding(),
    ),
    GetPage(
      name: _Paths.LOSS_PROFIT,
      page: () => const LossProfitView(),
      binding: LossProfitBinding(),
    ),
    GetPage(
      name: _Paths.LOSS_PROFIT_INFO,
      page: () => const LossProfitInfoView(),
      binding: LossProfitInfoBinding(),
    ),
    GetPage(
      name: _Paths.STOCK_LIST,
      page: () => const StockListView(),
      binding: StockListBinding(),
    ),
    GetPage(
      name: _Paths.SALES_REPORT,
      page: () => const SalesReportView(),
      binding: SalesReportBinding(),
    ),
    GetPage(
      name: _Paths.PURCHASE_REPORT,
      page: () => const PurchaseReportView(),
      binding: PurchaseReportBinding(),
    ),
    GetPage(
      name: _Paths.RETURN_SALES_REPORT,
      page: () => const ReturnSalesReportView(),
      binding: ReturnSalesReportBinding(),
    ),
    GetPage(
      name: _Paths.ALL_TRANSACTIONS_REPORT,
      page: () => const AllTransactionsReportView(),
      binding: AllTransactionsReportBinding(),
    ),
    GetPage(
      name: _Paths.LOSS_PROFIT_REPORT,
      page: () => const LossProfitReportView(),
      binding: LossProfitReportBinding(),
    ),
    GetPage(
      name: _Paths.CASH_TRANSACTION_REPORT,
      page: () => const CashTransactionReportView(),
      binding: CashTransactionReportBinding(),
    ),
    GetPage(
      name: _Paths.PARTY_STATEMENT_REPORT,
      page: () => const PartyStatementReportView(),
      binding: PartyStatementReportBinding(),
    ),
    GetPage(
      name: _Paths.ALL_PARTIES_REPORT,
      page: () => const AllPartiesReportView(),
      binding: AllPartiesReportBinding(),
    ),
    GetPage(
      name: _Paths.ITEM_DETAIL_REPORT,
      page: () => const ItemDetailReportView(),
      binding: ItemDetailReportBinding(),
    ),
    GetPage(
      name: _Paths.ITEM_WISE_DISCOUNT_REPORT,
      page: () => const ItemWiseDiscountReportView(),
      binding: ItemWiseDiscountReportBinding(),
    ),
    GetPage(
      name: _Paths.EXPENSE_REPORT,
      page: () => const ExpenseReportView(),
      binding: ExpenseReportBinding(),
    ),
    GetPage(
      name: _Paths.EXPENSE_CATEGORY_REPORT,
      page: () => const ExpenseCategoryReportView(),
      binding: ExpenseCategoryReportBinding(),
    ),
    GetPage(
      name: _Paths.INCOME_CATEGORY_REPORT,
      page: () => const IncomeCategoryReportView(),
      binding: IncomeCategoryReportBinding(),
    ),
    GetPage(
      name: _Paths.INCOME_REPORT,
      page: () => const IncomeReportView(),
      binding: IncomeReportBinding(),
    ),
    GetPage(
      name: _Paths.LOAN_STATEMENT_REPORT,
      page: () => const LoanStatementReportView(),
      binding: LoanStatementReportBinding(),
    ),
    GetPage(
      name: _Paths.MY_PROFILE,
      page: () => const MyProfileNewView(),
      binding: MyProfileBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_PROFILE,
      page: () => const EditProfileNewView(),
      binding: EditProfileBinding(),
    ),
    GetPage(
      name: _Paths.YOUR_PACKAGE,
      page: () => const YourPackageView(),
      binding: YourPackageBinding(),
    ),
    GetPage(
      name: _Paths.ADD_NEW_STORE,
      page: () => const AddNewStoreView(),
      binding: AddNewStoreBinding(),
    ),
    GetPage(
      name: _Paths.ALL_ONLINE_STORE_ITEM,
      page: () => const AllOnlineStoreItemView(),
      binding: AllOnlineStoreItemBinding(),
    ),
    GetPage(
      name: _Paths.MANAGE_STORE_ORDER,
      page: () => const ManageStoreOrderView(),
      binding: ManageStoreOrderBinding(),
    ),
    GetPage(
      name: _Paths.ORDER_DETAILS,
      page: () => const OrderDetailsView(),
      binding: OrderDetailsBinding(),
    ),
    GetPage(
      name: _Paths.SEND_SMS,
      page: () => const SendSmsView(),
      binding: SendSmsBinding(),
    ),
    GetPage(
      name: _Paths.ID_VERIFICATION,
      page: () => const IdVerificationView(),
      binding: IdVerificationBinding(),
    ),
    GetPage(
      name: _Paths.SCAN_ID,
      page: () => const ScanIdView(),
      binding: ScanIdBinding(),
    ),
    GetPage(
      name: _Paths.REVIEW_ID_INFO,
      page: () => const ReviewIdInfoView(),
      binding: ReviewIdInfoBinding(),
    ),
    GetPage(
      name: _Paths.BUY_SMS,
      page: () => const BuySmsView(),
      binding: BuySmsBinding(),
    ),
    GetPage(
      name: _Paths.SMS_HISTORY,
      page: () => const SmsHistoryView(),
      binding: SmsHistoryBinding(),
    ),
    GetPage(
      name: _Paths.CONFIRM_PAYMENT,
      page: () => const ConfirmPaymentView(),
      binding: ConfirmPaymentBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_WARRANTY,
      page: () => const ProductWarrantyView(),
      binding: ProductWarrantyBinding(),
    ),
    GetPage(
      name: _Paths.INCOME_LIST,
      page: () => const IncomeListView(),
      binding: IncomeListBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_INCOME_CATEGORY,
      page: () => const CreateIncomeCategoryView(),
      binding: CreateIncomeCategoryBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_INCOME,
      page: () => const CreateIncomeView(),
      binding: CreateIncomeBinding(),
    ),
    GetPage(
      name: _Paths.EXPENSE_LIST,
      page: () => const ExpenseListView(),
      binding: ExpenseListBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_EXPENSE,
      page: () => const CreateExpenseView(),
      binding: CreateExpenseBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_EXPENSE_CATEGORY,
      page: () => const CreateExpenseCategoryView(),
      binding: CreateExpenseCategoryBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.SETTINGS,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION,
      page: () => const NotificationView(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: _Paths.LANGUAGES,
      page: () => const LanguagesView(),
      binding: LanguagesBinding(),
    ),
    GetPage(
      name: _Paths.INVOICE_PRINT_SETTING,
      page: () => const InvoicePrintSettingView(),
      binding: InvoicePrintSettingBinding(),
    ),
    GetPage(
      name: _Paths.TERMS_CONDITIONS,
      page: () => const TermsConditionsView(),
      binding: TermsConditionsBinding(),
    ),
    GetPage(
      name: _Paths.ABOUT_US,
      page: () => const AboutUsView(),
      binding: AboutUsBinding(),
    ),
    GetPage(
      name: _Paths.EMPLOYEE_MANAGEMENT,
      page: () => const EmployeeManagementView(),
      binding: EmployeeManagementBinding(),
    ),
    GetPage(
      name: _Paths.ADD_EMPLOYEE,
      page: () => const AddEmployeeView(),
      binding: AddEmployeeBinding(),
    ),
    GetPage(
      name: _Paths.ADD_DESIGNATION,
      page: () => const AddDesignationView(),
      binding: AddDesignationBinding(),
    ),
    GetPage(
      name: _Paths.VIEW_EMPLOYEE_DETAILS,
      page: () => const ViewEmployeeDetailsView(),
      binding: ViewEmployeeDetailsBinding(),
    ),
    GetPage(
      name: _Paths.SUPPORT_HELPDESK,
      page: () => const SupportHelpdeskView(),
      binding: SupportHelpdeskBinding(),
    ),
    GetPage(
      name: _Paths.TOPUP,
      page: () => const TopupView(),
      binding: TopupBinding(),
    ),
    GetPage(
      name: _Paths.ADD_BALANCE,
      page: () => const AddBalanceView(),
      binding: AddBalanceBinding(),
    ),
    GetPage(
      name: _Paths.TOPUP_AMOUNT,
      page: () => const TopupAmountView(),
      binding: TopupAmountBinding(),
    ),
    GetPage(
      name: _Paths.TOPUP_TYPE,
      page: () => const TopupTypeView(),
      binding: TopupTypeBinding(),
    ),
    GetPage(
      name: _Paths.CONFIRM_TOPUP,
      page: () => const ConfirmTopupView(),
      binding: ConfirmTopupBinding(),
    ),
    GetPage(
      name: _Paths.TOPUP_LOADING,
      page: () => const TopupLoadingView(),
      binding: TopupLoadingBinding(),
    ),
    GetPage(
      name: _Paths.TOPUP_STATUS,
      page: () => const TopupStatusView(),
      binding: TopupStatusBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PRODUCT_VARIATION,
      page: () => const AddProductVariationView(),
      binding: AddProductVariationBinding(),
    ),
    GetPage(
      name: _Paths.OTP_VERIFICATION,
      page: () => const OtpVerificationView(),
      binding: OtpVerificationBinding(),
    ),
    GetPage(
      name: _Paths.WAREHOUSE_LIST,
      page: () => const WarehouseListView(),
      binding: WarehouseListBinding(),
    ),
    GetPage(
      name: _Paths.ADD_WAREHOUSE,
      page: () => const AddWarehouseView(),
      binding: AddWarehouseBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_COLOR_LIST,
      page: () => const ProductColorListView(),
      binding: ProductColorListBinding(),
    ),
    GetPage(
      name: _Paths.ADD_NEW_PRODUCT_COLOR,
      page: () => const AddNewProductColorView(),
      binding: AddNewProductColorBinding(),
    ),
    GetPage(
      name: _Paths.ADD_NEW_PRODUCT_SIZE,
      page: () => const AddNewProductSizeView(),
      binding: AddNewProductSizeBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_SIZE_LIST,
      page: () => const ProductSizeListView(),
      binding: ProductSizeListBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD,
      page: () => const ForgotPasswordNewView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: _Paths.NEW_PASSWORD,
      page: () => const NewPasswordNewView(),
      binding: NewPasswordBinding(),
    ),
    GetPage(
      name: _Paths.BANK_ACCOUNTS,
      page: () => const BankAccountsView(),
      binding: BankAccountsBinding(),
    ),
    GetPage(
      name: _Paths.ADD_BANK_ACCOUNT,
      page: () => const AddBankAccountView(),
      binding: AddBankAccountBinding(),
    ),
    GetPage(
      name: _Paths.ADD_SALE_RETURN,
      page: () => const AddSaleReturnView(),
      binding: AddSaleReturnBinding(),
    ),
    GetPage(
      name: _Paths.FEEDBACK_LIST,
      page: () => const FeedbackListView(),
      binding: FeedbackListBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_BRAND_MODEL_LIST,
      page: () => const ProductBrandModelListView(),
      binding: ProductBrandModelListBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PRODUCT_BRAND_MODEL,
      page: () => const AddProductBrandModelView(),
      binding: AddProductBrandModelBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP_WITH_PHONE,
      page: () => const SignupWithPhoneView(),
      binding: SignupWithPhoneBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP_WITH_EMAIL,
      page: () => const SignupWithEmailView(),
      binding: SignupWithEmailBinding(),
    ),
    GetPage(
      name: _Paths.OWNER_LOGIN,
      page: () => const OwnerLoginView(),
      binding: OwnerLoginBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_CAPACITY_LIST,
      page: () => const ProductCapacityListView(),
      binding: ProductCapacityListBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PRODUCT_CAPACITY,
      page: () => const AddProductCapacityView(),
      binding: AddProductCapacityBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_WEIGHT_LIST,
      page: () => const ProductWeightListView(),
      binding: ProductWeightListBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PRODUCT_WEIGHT,
      page: () => const AddProductWeightView(),
      binding: AddProductWeightBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_TYPE_LIST,
      page: () => const ProductTypeListView(),
      binding: ProductTypeListBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PRODUCT_TYPE,
      page: () => const AddProductTypeView(),
      binding: AddProductTypeBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_WARRANTY_LIST,
      page: () => const ProductWarrantyListView(),
      binding: ProductWarrantyListBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PRODUCT_WARRANTY,
      page: () => const AddProductWarrantyView(),
      binding: AddProductWarrantyBinding(),
    ),
    GetPage(
      name: _Paths.PRINT_INVOICE,
      page: () => const PrintInvoiceView(),
      binding: PrintInvoiceBinding(),
    ),
    GetPage(
      name: _Paths.DUE_LIST_REPORT,
      page: () => const DueListReportView(),
      binding: DueListReportBinding(),
    ),
    GetPage(
      name: _Paths.DUE_COLLECTION_REPORT,
      page: () => const DueCollectionReportView(),
      binding: DueCollectionReportBinding(),
    ),
    GetPage(
      name: _Paths.ADD_NEW_FEEDBACK,
      page: () => const AddNewFeedbackView(),
      binding: AddNewFeedbackBinding(),
    ),
    GetPage(
      name: _Paths.DAILY_COLLECTION_REPORT,
      page: () => const DailyCollectionReportView(),
      binding: DailyCollectionReportBinding(),
    ),
    GetPage(
      name: _Paths.LOAN_LIST,
      page: () => const LoanListView(),
      binding: LoanListBinding(),
    ),
    GetPage(
      name: _Paths.LOAN_DETAILS,
      page: () => const LoanDetailsView(),
      binding: LoanDetailsBinding(),
    ),
    GetPage(
      name: _Paths.LOAN_COLLECTION,
      page: () => const LoanCollectionView(),
      binding: LoanCollectionBinding(),
    ),
    GetPage(
      name: _Paths.INVOICE_PREFIX,
      page: () => const InvoicePrefixView(),
      binding: InvoicePrefixBinding(),
    ),
    GetPage(
      name: _Paths.WAREHOUSE_DETAILS,
      page: () => const WarehouseDetailsView(),
      binding: WarehouseDetailsBinding(),
    ),
    GetPage(
      name: _Paths.RETURN_LIST,
      page: () => const ReturnListView(),
      binding: ReturnListBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PURCHASE_RETURN,
      page: () => const AddPurchaseReturnView(),
      binding: AddPurchaseReturnBinding(),
    ),
    GetPage(
      name: _Paths.STOCK_TRANSFER,
      page: () => const StockTransferView(),
      binding: StockTransferBinding(),
    ),
    GetPage(
      name: _Paths.RETURN_PURCHASE_REPORT,
      page: () => const ReturnPurchaseReportView(),
      binding: ReturnPurchaseReportBinding(),
    ),
    GetPage(
      name: _Paths.SET_DEFAULT_DEVICES,
      page: () => const SetDefaultDevicesView(),
      binding: SetDefaultDevicesBinding(),
    ),
  ];
}
