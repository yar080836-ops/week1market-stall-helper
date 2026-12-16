# Market Stall Helper

## 1. What the Program Does and How to Run It

The Market Stall Helper is a Dart program designed to help Ekai manage his tilapia fish stall in Kalokol. It calculates the price of fish depending on the kilograms purchased, applies discounts for customers who buy 10 kilograms or more, displays a price list, calculates daily sales and provides market advice.

The program also calculates how many weeks Ekai needs to save enough money to buy a solar panel.

To run the program, open the project folder in VS Code or Terminal and type:

```bash
dart run market_stall_helper.dart
```

## 2. How Variables and Data Types Are Used

The program uses different variables and data types to store information.

- `String owner = 'Ekai';` stores the stall owner's name.
- `String stall = 'Fish Stall';` stores the type of stall.
- `String town = 'Kalokol';` stores the town.
- `int kg = 7;` stores the number of kilograms purchased.
- `const int pricePerKg = 250;` stores the fixed price of one kilogram of tilapia.

The String data type stores text, while int stores whole numbers. The const keyword makes the price per kilogram a constant value that cannot be changed while the program runs.

## 3. How Conditionals Are Used

The program uses if, else if and else statements to make decisions.

The `applyDiscount(int total, int kg)` function checks whether a customer buys 10 kilograms or more. If the customer buys at least 10 kilograms, the program applies a 10% discount. Otherwise, the customer pays the normal price.

The `marketAdvice(int total)` function checks the total sales and gives advice:

- If sales are KES 3000 or more, it displays "Great day!"
- If sales are KES 1500 or more, it displays "Fair day."
- Otherwise, it displays "Slow day. Try the evening crowd."

## 4. How Loops Are Used

The program uses two types of loops.

The `for` loop displays the price list from 1 kilogram to 12 kilograms. It calculates the price for each quantity and applies the discount where necessary.

The `while` loop calculates how many weeks Ekai needs to save money for a solar panel costing KES 12000. Since he saves KES 1500 every week, the loop continues until his savings reach the required amount.

## 5. How Functions Are Used

The program uses the following functions:

### printStallCard()
Parameters:
- owner (String)
- stall (String)
- town (String)
- phone (String, default value is 'Not available')

It prints the stall owner's information in a neat card. It returns nothing (void).

### calculateTotal(int kg, int pricePerKg)
Parameters:
- kg
- pricePerKg

It multiplies kilograms by the price per kilogram and returns the total price as an int.

### applyDiscount(int total, int kg)
Parameters:
- total
- kg

It checks whether the customer qualifies for a discount and returns the final price as an int.

### marketAdvice(int total)
Parameter:
- total

It checks the daily sales and returns appropriate market advice as a String.

### main()
It is the main function that runs the program. It calls the other functions, uses variables, displays the price list and calculates savings. It returns nothing (void).

## 6. Changes for a Stall in My Community

The program currently uses Ekai's tilapia fish stall in Kalokol as the example. The owner, stall name, town and price per kilogram are stored in variables and can be changed to represent a real stall in my community.

For example, I can replace the fish stall details with the name of a local business and update the price to match the actual market price.

## 7. Challenges and How I Resolved Them

One challenge was understanding how to calculate a discount when a customer buys 10 kilograms or more. I resolved this by using an if statement and the integer division operator `~/` to calculate the discount in whole shillings.

Another challenge was understanding how to use loops. I used a for loop to display the price list and a while loop to calculate the number of weeks needed to save for the solar panel.

I also learned how to use functions to organize the program into smaller parts, making the code easier to understand, test and maintain.

## Conclusion

This assignment helped me understand how to use Dart variables, data types, operators, conditional statements, loops and functions to solve a real-life business problem. The Market Stall Helper makes calculating fish prices, discounts, daily sales and savings easier.
