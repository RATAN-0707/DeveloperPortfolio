# System Profile and Linux Documentation

## 1. System Hardware Specifications

| Component | Specification |
|---|---|
| CPU Model | [Enter CPU model from lscpu] |
| Number of CPU Cores | [Enter core count] |
| Total RAM | [Enter total RAM from free -h] |
| Available RAM | [Enter available RAM from free -h] |
| Primary Storage | [Enter device and size from lsblk] |
| Storage Type | [SSD/HDD/Virtual storage, as identifiable] |
| Operating System | [Enter OS name and version] |
| Kernel Version | [Enter kernel version from uname -r] |

## 2. Binary Number Representation

### A. Decimal 75 to Binary

Repeated division by 2:

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading remainders from bottom to top:

**75 (Decimal) = 1001011 (Binary)**

### B. Binary 110101 to Decimal

Using positional weights:

| Binary Digit | Position | Calculation |
|---|---:|---:|
| 1 | 5 | 1 × 32 = 32 |
| 1 | 4 | 1 × 16 = 16 |
| 0 | 3 | 0 × 8 = 0 |
| 1 | 2 | 1 × 4 = 4 |
| 0 | 1 | 0 × 2 = 0 |
| 1 | 0 | 1 × 1 = 1 |

Total = 32 + 16 + 4 + 1 = **53**

Therefore, **110101 (Binary) = 53 (Decimal)**.

### 3. Why Computers Use Binary

Computers use binary because electronic circuits can reliably represent two states, ON (1) and OFF (0). These two states make storing and processing digital information reliable.
