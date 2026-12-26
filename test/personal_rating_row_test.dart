import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/rating_display.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('a personal rating leads the row without any picker setup',
      (tester) async {
    await tester.pumpWidget(
      _app(
        const RatingsRow(
          ratings: {},
          communityRating: 7.8,
          personalRating: 9.0,
        ),
      ),
    );

    expect(find.text('9'), findsOneWidget);
    expect(find.text('7.8'), findsOneWidget);
    final personal = tester.getTopLeft(find.text('9'));
    final community = tester.getTopLeft(find.text('7.8'));
    expect(personal.dx, lessThan(community.dx));
  });

  testWidgets('an unrated item renders no personal slot', (tester) async {
    await tester.pumpWidget(
      _app(const RatingsRow(ratings: {}, communityRating: 7.8)),
    );

    expect(find.text('7.8'), findsOneWidget);
    expect(find.text('My Rating'), findsNothing);
  });

  testWidgets(
      'with the extra ratings picker active the personal slot needs enabling',
      (tester) async {
    await tester.pumpWidget(
      _app(
        const RatingsRow(
          ratings: {},
          personalRating: 9.0,
          enableAdditionalRatings: true,
          enabledRatings: 'stars,imdb',
        ),
      ),
    );
    expect(find.text('9'), findsNothing);

    await tester.pumpWidget(
      _app(
        const RatingsRow(
          ratings: {},
          personalRating: 9.0,
          enableAdditionalRatings: true,
          enabledRatings: 'personal,stars,imdb',
        ),
      ),
    );
    expect(find.text('9'), findsOneWidget);
  });

  testWidgets('with the extra ratings off an unchecked server rating is hidden',
      (tester) async {
    await tester.pumpWidget(
      _app(
        const RatingsRow(
          ratings: {},
          communityRating: 7.8,
          criticRating: 87,
          personalRating: 9.0,
          enabledRatings: 'tomatoes',
        ),
      ),
    );

    expect(find.text('7.8'), findsNothing);
    expect(find.text('87%'), findsOneWidget);
    expect(find.text('9'), findsOneWidget);
  });

  test('a row with nothing left to draw gives its caller nothing', () {
    const checked = RatingsRow(ratings: {}, communityRating: 7.8);
    const unchecked = RatingsRow(
      ratings: {},
      communityRating: 7.8,
      enabledRatings: '',
    );
    expect(checked.orNull, isNotNull);
    expect(unchecked.orNull, isNull);
  });
}
