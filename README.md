# arbitrage_calculator

An arbitrage calculator, also known as a surebet calculator, 
is a tool used primarily by sports bettors to identify arbitrage 
opportunities in betting. Arbitrage in sports betting is a strategy 
that involves placing bets on all possible outcomes of a sporting 
event with different bookmakers, in a way that guarantees a profit 
regardless of the outcome of the event.

## Getting Started

This project is a starting point for a Flutter application.

## Calculation example
Let's assume a football match with the following odds offered by different bookmakers:

Odds for “Team A wins”: 2.10
Odds for “Draw”: 3.50
Odds for “Team B wins”: 3.80
The arbitrage calculator calculates the reciprocals of the odds and adds them:
1
2.10
+
1
3.50
+
1
3.80
=
0.476
+
0.286
+
0.263
=
1.025
2.10
1
​
+
3.50
1
​
+
3.80
1
​
=0.476+0.286+0.263=1.025

In this example, the sum of the reciprocals of the odds is greater than 1, 
which means that there is no arbitrage opportunity. If the sum was less than 1, 
the calculator would have found an opportunity and calculated how to distribute 
the bets to guarantee a profit.
