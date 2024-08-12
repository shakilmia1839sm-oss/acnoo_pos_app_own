class AcnooAppApi {
  // final String baseUrl = 'https://acnoopos.com/api/v1';
  final String baseUrl = 'https://acnoopos.acnoohost.com/api/v1';
  final String localBaseUrl = "apiCache";
  // final String imageBaseUrl = 'https://acnoopos.com/';
  final String imageBaseUrl = 'https://acnoopos.acnoohost.com/';
  final String userLogin = '/user-login';
  final String logOut = '/sign-out';
  final String userRegister = '/user-registration';
  final String otpVerification = '/user-verification';
  final String forgotPassword = '/send-reset-otp';
  final String resetPassword = '/reset-password';
  final String resendOtp = '/user-otp-resend';
  final String userInfo = '/user-info';
  final String prefixInvoice = '/prefix-invoice';
  final String profileUpdate = "/profile-update";
  final String businessCategories = '/business-categories';
  final String languages = '/language';
  final String countries = '/countries';
  final String businessSettings = '/business-setting';
  final String currency = '/currencies';

  // Overviews
  final String itemOverview = "/item-overview";
  final String saleOverview = "/sale-overview";
  final String purchaseOverview = "/purchase-overview";
  final String incomeExpenseOverview = "/income-expense-overview";
  final String lossProfitOverview = "/loss-profit-overview";
  final String salesGraphOverview = "/sale-chart-overview";
  final String purchaseGraphOverview = "/purchase-chart-overview";
  final String overviewApp = "/dashboard-overview-app";

  //Products
  final String productList = '/products';
  final String productByCode = '/product-by-code';
  final String productListSearch = '/product-search';
  final String categorylist = '/product-category';
  final String brandList = '/brand';
  final String unitList = '/unit';
  final String warehouseList = '/warehouse';
  final String stockTransfer = '/stock-transfer';
  final String productColor = "/color";
  final String productSize = "/size";
  final String productBrandModel = "/pmodel";
  final String productCapacity = "/capacity";
  final String productWeight = "/weight";
  final String productType = "/type";
  final String productWarranty = "/warranty";

  //Parties
  final String partiesList = "/party";
  final String customerList = "/customers";
  final String partyLedgerList = "/party-ledger";
  final String partyLedgerDetails = "/party-ledger-details";
  final String partyStatementDetails = "/party-statement-details";

  //Sales
  final String sale = "/sale";
  final String installmentDays = "/days";
  final String installmentType = "/installment-type";
  final String paymentType = "/payment-type";
  final String saleReturn = "/sale-return";
  final String saleLossProfit = "/sale-loss-profit";

  //Due
  final String dueList = '/due-list';
  final String dueCollect = '/due-collect';
  final String duePayment = '/due-purchase';
  final String dueCollectionList = '/due-payment-collect-sp';

  //Purchase
  final String purchase = "/purchase";
  final String purchaseReturn = "/purchase-return";

  //Banks
  final String banks = "/bank";

  //Income-Expense
  final String incomeExpenseCategoryList = "/income-expense-category";
  final String incomeList = "/income";
  final String expenseList = "/expense";

  // Plans & Subscription
  final String planHistory = "/plan-history";
}
