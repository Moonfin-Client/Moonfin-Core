// Stage puts Play across the poster's column and the circles on the line
// under it; Spotlight keeps Play inline with them. How many buttons each shows
// comes from what its column holds, so a large UI scale never wraps the row.
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';

void main() {
  ({int circles, double spacing}) layout(double width, {double scale = 1.0}) =>
      DetailActionButtonsState.stackedRowLayout(width, scale: scale);

  // How wide a line of the circles is with the gap the layout picked.
  double line(double width, {double scale = 1.0}) {
    final l = layout(width, scale: scale);
    return l.circles * 52.0 * scale + (l.circles - 1) * l.spacing;
  }

  // The desktop column is 300 wide. Five circles take 5 * 52 + 4 * 8 = 292.
  test('a 300 column at normal scale holds five circles, 10 apart', () {
    expect(layout(300).circles, 5);
    expect(layout(300).spacing, closeTo(10, 0.02));
  });

  // Four circles at 1.3 need 4 * 67.6 + 3 * 10.4 = 301.6, so the gap closes
  // a little rather than leaving a short line of three.
  test('at 1.3 four circles fit by closing the gap a little', () {
    expect(layout(300, scale: 1.3).circles, 4);
    expect(layout(300, scale: 1.3).spacing, closeTo(9.87, 0.02));
  });

  test('the gap never closes past three quarters of the usual one', () {
    // Six circles at 0.9 would need gaps of 3.8 against a usual 7.2.
    expect(layout(300, scale: 0.9).circles, 5);
    expect(layout(300, scale: 1.6).circles, 3);
  });

  // A TV lays the page out 1150 wide, which makes the column 233.
  test('the TV column holds four circles', () {
    expect(layout(233).circles, 4);
  });

  test('a full line ends flush with the column without passing it', () {
    for (final width in [140.0, 200.0, 233.0, 259.0, 300.0]) {
      for (final scale in [0.9, 1.0, 1.15, 1.3, 1.45, 1.6]) {
        final w = line(width, scale: scale);
        expect(w, lessThanOrEqualTo(width), reason: '$width at $scale');
        if (layout(width, scale: scale).circles > 1) {
          expect(w, closeTo(width, 0.05), reason: '$width at $scale');
        }
      }
    }
  });

  test('a column with room for one circle keeps the usual gap', () {
    expect(layout(60), (circles: 1, spacing: 8.0));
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

  // Three with one circle grown take 2 * 8 + 200 + 54 + 52 = 322.
  test('the Modern hero holds three buttons at 360 and eight at 680', () {
    expect(inline(360), 3);
    expect(inline(680), 8);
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
