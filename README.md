# Capital Gains

## Overview

This application is a specialized utility designed to calculate tax liabilities based on stock market capital gains and losses. It processes transaction data to determine the net taxable amount, ensuring financial precision by avoiding floating-point errors.

## Key Technical & Architectural Decisions
- **Financial Precision with BigDecimal:** I avoided standard Float types to prevent the rounding errors common in floating-point math. All monetary logic uses big_decimal to guarantee 100% accuracy down to the smallest currency unit.
- **Minimalist Dependencies:** The project relies on standard libraries (`json`, `big_decimal`) and `zeitwerk`. I chose `zeitwerk` because it’s the industry standard for clean, efficient dependency management in Ruby.
- **Domain-Driven Structure:** The logic is split into clear modules (e.g., separating data parsing from calculation logic). This makes the system easy to scale with new tax rules or asset types and allows the core business logic to be tested in isolation using simple data types.
- **Flexible I/O:** The tool supports both file-based input and STDIN, making it easy to pipe data from other processes.

## Usage

```shell
$ docker-compose run --rm capital_gains
[{"operation":"buy","unit-cost":10.00,"quantity":100},{"operation":"sell","unit-cost":15.00,"quantity":50},{"operation":"sell","unit-cost":15.00,"quantity":50}]
[{"tax":0.0},{"tax":0.0},{"tax":0.0}]

$ docker-compose run --rm capital_gains < inputs/case1.jsonl
[{"tax":0.0},{"tax":0.0},{"tax":0.0}]
```

## Tests

```shell
$ docker-compose run --rm unit_tests
..........

Finished in 0.02433 seconds (files took 0.3342 seconds to load)
10 examples, 0 failures

$ docker-compose run --rm integration_tests
....

Finished in 4.3 seconds (files took 0.2662 seconds to load)
4 examples, 0 failures
```
