// Stage puts Play across the poster's column and the circles on the line
// under it; Spotlight keeps Play inline with them. How many buttons each shows
// comes from what its column holds, so a large UI scale never wraps the row.
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';

void main() {
  int capacity(double width, {double scale = 1.0, bool compact = false}) =>
      DetailActionButtonsState.stackedRowCapacity(
        width,
        compact: compact,
        scale: scale,
      );

  // The desktop column is 300 wide. Five circles take 5 * 52 + 4 * 8 = 292.
  test('a 300 column at normal scale holds Play and five circles', () {
    expect(capacity(300), 6);
    expect(capacity(300, scale: 0.9), 6);
  });

  test('a larger UI scale fits fewer circles instead of wrapping', () {
    expect(capacity(300, scale: 1.15), 5);
    // Four circles at 1.3 need 4 * 67.6 + 3 * 10.4 = 301.6.
    expect(capacity(300, scale: 1.3), 4);
    expect(capacity(300, scale: 1.6), 4);
  });

  // A TV lays the page out 1150 wide, which makes the column 233.
  test('the TV column holds Play and four circles', () {
    expect(capacity(233), 5);
    expect(capacity(231), 4);
  });

  test('a row exactly as wide as its circles still fits them', () {
    expect(capacity(292), 6);
    expect(capacity(291.9), 5);
    // 4 * 67.6 + 3 * 10.4, which floating point lands a hair short of 4 slots.
    expect(capacity(301.6, scale: 1.3), 5);
  });

  // A compact row counts only the circles, which are 48 wide, 4 apart.
  test('a compact row counts circle slots only', () {
    expect(capacity(300, compact: true), 5);
    expect(capacity(300, compact: true, scale: 1.6), 5);
  });

  double spread(double width, {double scale = 1.0, bool compact = false}) =>
      DetailActionButtonsState.stackedRowSpacing(
        width,
        compact: compact,
        scale: scale,
      );

  // A full line of circles ends at the column's edge, under Play's.
  test('the circles spread to fill the line under Play', () {
    for (final (width, scale) in [(300.0, 1.0), (233.0, 1.0), (300.0, 1.3)]) {
      final slots = capacity(width, scale: scale) - 1;
      final line = slots * 52.0 * scale + (slots - 1) * spread(width, scale: scale);
      expect(line, lessThanOrEqualTo(width));
      expect(line, closeTo(width, 0.01));
    }
    // 300 holds five circles: (300 - 5 * 52) / 4.
    expect(spread(300), closeTo(10, 0.01));
  });

  test('a column with one slot keeps the normal gap', () {
    expect(spread(60), 8);
  });

  int inline(double width, {double scale = 1.0}) =>
      DetailActionButtonsState.inlineRowCapacity(
        width,
        8.0 * scale,
        scale: scale,
      );

  // Spotlight's narrowest hero is 450. Five buttons with one circle grown to
  // 200 take 442; six take 502.
  test('the narrowest Spotlight hero holds five buttons', () {
    expect(inline(450), 5);
    expect(inline(441), 4);
  });

  test('a larger UI scale fits fewer inline buttons', () {
    // Four at 1.3 take 3 * 10.4 + 260 + 70.2 + 2 * 67.6 = 496.6.
    expect(inline(450, scale: 1.3), 3);
    expect(inline(500, scale: 1.3), 4);
  });

  test('a wide hero holds more than Spotlight ever shows', () {
    expect(inline(1100), greaterThan(5));
  });
}
