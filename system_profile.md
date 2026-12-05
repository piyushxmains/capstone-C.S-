# Workstation System Profile

> **Note:** Replace the placeholder values in the table below with the exact outputs from `lscpu`, `free -h`, `lsblk`, and `uname -a` on your lab machine.

| Component | Specification |
| :--- | :--- |
| **CPU Model & Cores** | `[Run: lscpu | grep -E "Model name|CPU\(s\):"]` (e.g., Intel(R) Core(TM) i5-1240P — 12 Cores) |
| **Total & Available RAM** | `[Run: free -h]` (e.g., 16Gi Total / 11Gi Available) |
| **Primary Storage** | `[Run: lsblk -d -o NAME,SIZE,ROTA]` (e.g., 512GB NVMe SSD — ROTA=0) |
| **OS & Kernel Version** | `[Run: uname -a]` (e.g., Ubuntu 24.04.1 LTS — Linux 6.8.0-49-generic x86_64) |

---

## Binary Number Representation

### 1. Decimal `75` to Binary (Repeated Division by 2)

- `75 ÷ 2 = 37` remainder **1** (LSB)
- `37 ÷ 2 = 18` remainder **1**
- `18 ÷ 2 = 9` remainder **0**
- `9 ÷ 2 = 4` remainder **1**
- `4 ÷ 2 = 2` remainder **0**
- `2 ÷ 2 = 1` remainder **0**
- `1 ÷ 2 = 0` remainder **1** (MSB)

Reading the remainders from bottom to top: **$75_{10} = 1001011_2$**

### 2. Binary `110101` to Decimal (Positional Weight Method)

| Bit Position | $2^5$ | $2^4$ | $2^3$ | $2^2$ | $2^1$ | $2^0$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Positional Weight** | 32 | 16 | 8 | 4 | 2 | 1 |
| **Binary Digit** | 1 | 1 | 0 | 1 | 0 | 1 |
| **Product** | 32 | 16 | 0 | 4 | 0 | 1 |

$$32 + 16 + 0 + 4 + 0 + 1 = 53_{10}$$

Result: **$110101_2 = 53_{10}$**

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital circuits rely on transistors that operate reliably in two distinct voltage states—ON (1) and OFF (0)—which minimizes signal noise and hardware complexity.
