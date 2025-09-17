import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:restaurant_app/main.dart';

import 'robot/restaurant_robot.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets("Integrate restaurant list to detail", (tester) async {
    final restaurantRobot = RestaurantRobot(tester);

    await restaurantRobot.loadUI(const MyApp());

    await restaurantRobot.enterSearchQuery("Kafe Kita");
    await restaurantRobot.tapRestaurantCard();
    await restaurantRobot.checkResultText("Kafe Kita");
  });
}
