import '../modules/bottom_bar/model/customer_model.dart';
import '../modules/bottom_bar/model/get_branch_list_model.dart';
import '../modules/bottom_bar/model/get_gst_model.dart';
import '../modules/bottom_bar/model/get_item_list.dart';

class Constants {
  static String baseUrl = 'https://fraxinuswebapis.azurewebsites.net/api/';
  static String apiKey = '';

  static String sendOTP = 'User/SendOTP';
  static String IsUserIsAdmin = 'User/IsUserIsAdmin';
  static String CustomerSignup = 'User/CustomerSignup';
  static String getCustomerList = 'Master/GetCustomerList';
  static String getGstTaxList = 'Master/GetGstTaxList';
  static String getItemList = 'Master/GetItemList';
  static String getBranchList = 'Master/GetBranchList';
  static String salesNextSerialNo = 'SaleInvoice/NextSerialNo';
  static String saveSaleInvoice = 'SaleInvoice/SaveSaleInvoice';
  static String saleInvoicePDFUrl = 'SaleInvoice/SaleInvoicePDFurl';
  static String getSalesPersonList = 'Master/GetSalesPersonList';
  static String saleInvoiceList = 'SaleInvoice/SaleInvoiceList';
  static String getUserPermissions = 'Master/GetUserPermissions';
  static String login =
      'https://fraxinuswebapis.azurewebsites.net/api/User/UserLogin';
  static String YYYY_MM_DD_HH_MM_SS_24 = 'yyyy-MM-dd HH:mm:ss';

  static List<CustomerData> customerList = [];
  static List<GetGstData> gstList = [];
  static List<ItemData> itemList = [];
  static List<ItemData> categoryWiseItemList = [];
  static List<BranchData> branchList = [];
  static bool isAddAllowed = false;
}

List<ItemData> filteredItems = [];
List<CustomerData> filteredCustomer = [];
List<GetGstData> filteredGst = [];
List<BranchData> filteredBranch = [];
