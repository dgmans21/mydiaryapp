import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:photo_diary/main.dart';

void main() {
  testWidgets('월간 달력이 보인다', (tester) async {
    await initializeDateFormatting('ko_KR');
    await tester.pumpWidget(const PhotoDiaryApp());
    await tester.pumpAndSettle();

    expect(find.text('다이어리'), findsOneWidget);
    final now = DateTime.now();
    expect(find.textContaining('${now.year}년 ${now.month}월'), findsWidgets);
  });
}
