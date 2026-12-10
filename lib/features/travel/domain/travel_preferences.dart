enum PlaceCategory {
  mountains('Mountains'),
  trekking('Trekking'),
  sightseeing('Sightseeing'),
  beach('Beach'),
  river('River'),
  heritage('Heritage'),
  wildlife('Wildlife'),
  city('City'),
  food('Food');

  const PlaceCategory(this.label);
  final String label;
}

enum PlaceGroup {
  popular('Popular / hot spots'),
  underrated('Underrated'),
  hiddenGem('Hidden gems');

  const PlaceGroup(this.label);
  final String label;
}

enum TravelSort {
  recommended('Recommended'),
  rating('Highest rated'),
  popular('Most popular'),
  priceLow('Budget: low to high'),
  priceHigh('Budget: high to low'),
  name('Name A–Z');

  const TravelSort(this.label);
  final String label;
}

String money(num amount, String currency) {
  // 12750 -> 12,750 so long amounts stay readable.
  final digits = amount.toStringAsFixed(0);
  final negative = digits.startsWith('-');
  final grouped = (negative ? digits.substring(1) : digits).replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  return '${negative ? '-' : ''}${currency == 'INR' ? '₹' : '\$'}$grouped $currency';
}

String shortDate(DateTime date) => '${date.day}/${date.month}/${date.year}';
String clockTime(int minutes) =>
    '${(minutes ~/ 60).toString().padLeft(2, '0')}:${(minutes % 60).toString().padLeft(2, '0')}';
