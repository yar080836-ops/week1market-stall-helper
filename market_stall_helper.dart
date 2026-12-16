
void printStallCard({
  required String owner,
  required String stall,
  required String town,
  String phone = 'Not available',
}) {
  print('------------------------------');
  print('          STALL CARD');
  print('------------------------------');
  print('Owner: $owner');
  print('Stall: $stall');
  print('Town: $town');
  print('Phone: $phone');
  print('------------------------------');
}

int calculateTotal(int kg, int pricePerKg) {
  return kg * pricePerKg;
}

int applyDiscount(int total, int kg) {
  if (kg >= 10) {
    return total - (total * 10 ~/ 100);
  } else {
    return total;
  }
}

String marketAdvice(int total) {
  if (total >= 3000) {
    return 'Great day!';
  } else if (total >= 1500) {
    return 'Fair day.';
  } else {
    return 'Slow day. Try the evening crowd.';
  }
}

void main() {
  // Variables and constants
  String owner = 'Ekai';
  String stall = 'Fish Stall';
  String town = 'Kalokol';
  const int pricePerKg = 250;

  // 1. Print the stall card
  printStallCard(
    owner: owner,
    stall: stall,
    town: town,
  );

  // 2. Calculate the total price for 7 kg
  int kg = 7;
  int total = calculateTotal(kg, pricePerKg);

  print('\nTOTAL PRICE');
  print('$kg kg of tilapia costs KES $total');

  // 3. Calculate the price after discount
  int discountedTotal = applyDiscount(total, kg);
  print('Price after discount: KES $discountedTotal');

  // 4. Print the price list from 1 kg to 12 kg
  print('\nPRICE LIST');
  print('------------------------------');

  for (int i = 1; i <= 12; i++) {
    int price = calculateTotal(i, pricePerKg);
    int finalPrice = applyDiscount(price, i);

    print('$i kg = KES $finalPrice');
  }

  // 5. Calculate today's sales
  int soldKg = 14;
  int salesTotal = calculateTotal(soldKg, pricePerKg);
  int finalSales = applyDiscount(salesTotal, soldKg);

  print('\nTODAY\'S SALES');
  print('Fish sold: $soldKg kg');
  print('Total before discount: KES $salesTotal');
  print('Total after discount: KES $finalSales');
  print('Market advice: ${marketAdvice(finalSales)}');

  // 6. Calculate weeks needed to save for a solar panel
  int solarPanelCost = 12000;
  int weeklySavings = 1500;
  int savings = 0;
  int weeks = 0;

  print('\nSOLAR PANEL SAVINGS');

  while (savings < solarPanelCost) {
    savings += weeklySavings;
    weeks++;
  }

  print('Solar panel cost: KES $solarPanelCost');
  print('Weekly savings: KES $weeklySavings');
  print('Weeks needed: $weeks weeks');
  print('Total savings: KES $savings');
}
