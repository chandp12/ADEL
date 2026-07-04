import 'package:flutter_test/flutter_test.dart';
import 'package:petshop_app/main.dart';

void main() {
  testWidgets('petshop app shows login screen', (tester) async {
    await tester.pumpWidget(const PetshopApp());
    await tester.pumpAndSettle();

    expect(find.text('Toko Hewan Online'), findsWidgets);
    expect(find.textContaining('Masuk'), findsAtLeastNWidgets(1));
  });
}
