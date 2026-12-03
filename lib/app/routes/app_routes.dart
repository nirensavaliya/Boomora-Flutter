part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const LOGIN = _Paths.LOGIN;
  static const SIGNUP = _Paths.SIGNUP;
  static const COMPANY_CODE = _Paths.COMPANY_CODE;
  static const BOTTOM_BAR = _Paths.BOTTOM_BAR;
  static const SALE_INVOICE = _Paths.SALE_INVOICE;
  static const PDF_VIEW = _Paths.PDF_VIEW;
  static const CUSTOMER_Main_VIEW = _Paths.CUSTOMER_Main_VIEW;
  static const USER_MAIN_VIEW = _Paths.USER_MAIN_VIEW;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const LOGIN = '/login';
  static const SIGNUP = '/signup';
  static const COMPANY_CODE = '/company-code';
  static const BOTTOM_BAR = '/bottom-bar';
  static const SALE_INVOICE = '/sale-invoice';
  static const PDF_VIEW = '/pdf-view';
  static const CUSTOMER_Main_VIEW = '/customerMainView';
  static const USER_MAIN_VIEW = '/USER_MAIN_VIEW';
}
