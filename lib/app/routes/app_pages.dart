import 'package:get/get.dart';

import '../modules/SignUp/bindings/signup_binding.dart';
import '../modules/SignUp/views/signup_view.dart';
import '../modules/company_code/bindings/company_code_binding.dart';
import '../modules/company_code/views/company_code_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/placeholders/home_placeholders.dart';
import '../modules/sale_invoice/bindings/sale_invoice_binding.dart';
import '../modules/sale_invoice/views/sale_invoice_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => const SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.COMPANY_CODE,
      page: () => const CompanyCodeView(),
      binding: CompanyCodeBinding(),
    ),
    GetPage(
      name: _Paths.SALE_INVOICE,
      page: () => const SaleInvoiceView(),
      binding: SaleInvoiceBinding(),
    ),
    GetPage(
      name: _Paths.BOTTOM_BAR,
      page: () => const AdminHomePlaceholder(),
    ),
    GetPage(
      name: _Paths.USER_MAIN_VIEW,
      page: () => const EmployeeHomePlaceholder(),
    ),
    GetPage(
      name: _Paths.CUSTOMER_Main_VIEW,
      page: () => const CustomerHomePlaceholder(),
    ),
    GetPage(
      name: _Paths.PDF_VIEW,
      page: () => const PdfViewPlaceholder(),
    ),
  ];
}
