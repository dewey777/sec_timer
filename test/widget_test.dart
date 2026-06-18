import 'package:flutter_test/flutter_test.dart';
import 'package:sec_money/main.dart';

void main() {
  testWidgets('App launches and shows welcome screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SecMoneyApp());
    await tester.pumpAndSettle();

    // 설정 안 된 상태면 환영 화면이 보여야 함
    expect(find.text('급여 카운터'), findsOneWidget);
    expect(find.text('설정하기'), findsOneWidget);
  });
}
