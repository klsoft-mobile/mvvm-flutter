import '../navigator/app_navigator.dart';
import '../navigator/app_navigator_impl.dart';

class NavigatorServiceLocator {
  static AppNavigator getAppNavigator() {
    return AppNavigatorImpl();
  }
}
