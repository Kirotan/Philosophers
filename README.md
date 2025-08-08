# 🧠 Philosophers

**Dining Philosophers Problem** — A concurrency challenge solved with POSIX threads, developed as part of the 42 curriculum. The goal is to simulate philosophers who alternate between **eating**, **sleeping**, and **thinking** without deadlocks, starvation, or data races.

---

## 📑 Table of Contents

1. [Overview](#overview)
2. [Features](#features)
3. [Directory Structure](#directory-structure)
4. [Getting Started](#getting-started)
5. [Usage](#usage)
6. [Arguments](#arguments)
7. [Implementation Details](#implementation-details)
8. [Example Output](#example-output)
9. [Testing & Debugging](#testing-debugging)
10. [Make Targets](#make-targets)
11. [Troubleshooting](#troubleshooting)
12. [Project Context](#project-context)

---

<a id="overview"></a>

## ✨ Overview

The **Dining Philosophers** problem illustrates synchronization issues in concurrent programming:

* Each philosopher is a **thread**.
* Each fork is a **mutex** guarding shared state.
* The simulation ends if a philosopher dies (exceeds `time_to_die`) or when an optional eat count is reached.
* Console output is synchronized to remain readable.

---

<a id="features"></a>

## ⚙️ Features

* **POSIX threads** (`pthread`) concurrency model
* **Mutex-protected** forks and logger
* **Millisecond-accurate** timing
* **Deadlock-free** strategy (ordered fork picking / odd-even scheme)
* Optional **eat count** to stop the simulation

---

<a id="directory-structure"></a>

## 🗂️ Directory Structure

```text
philo/
├── include/           # Header files (philo.h)
├── src/               # Source code
│   ├── check_error.c
│   ├── freeing_machine.c
│   ├── ft_fork.c
│   ├── ft_gotto_odd.c
│   ├── ft_gotto.c
│   ├── ft_thanatos.c
│   ├── get_data.c
│   ├── hammer.c
│   ├── mechanism.c
│   ├── philo.c
│   └── utils.c
├── Makefile
└── README.md          # You are here
```

> File names shown reflect a typical organization; adjust to match your repo.

---

<a id="getting-started"></a>

## 🚀 Getting Started

### Prerequisites

* **gcc/clang** (C99)
* **make**
* **pthread** (POSIX threads)

### Build

```bash
# Clone repository
git clone https://github.com/<your-username>/philosophers.git
cd philosophers

# Compile
make
```

This produces the `./philo` executable.

---

<a id="usage"></a>

## 📚 Usage

```bash
./philo <number_of_philosophers> <time_to_die> <time_to_eat> <time_to_sleep> [number_of_times_each_philosopher_must_eat]
```

Example:

```bash
./philo 5 800 200 200
```

---

<a id="arguments"></a>

## 🔢 Arguments

1. **number\_of\_philosophers** — number of philosophers and forks (> 0)
2. **time\_to\_die** — ms a philosopher can live without eating
3. **time\_to\_eat** — ms spent eating
4. **time\_to\_sleep** — ms spent sleeping
5. *(optional)* **number\_of\_times\_each\_philosopher\_must\_eat** — stop condition when all have eaten at least N times

Input must contain **valid 32-bit signed integers**, no duplicates, and follow project constraints.

---

<a id="implementation-details"></a>

## 🔍 Implementation Details

* **Threads:** one thread per philosopher; an additional monitor loop watches for deaths and completion.
* **Forks:** array of `pthread_mutex_t`; philosophers lock two forks to eat.
* **Deadlock avoidance:** pick forks in a strict order (e.g., lower index first) **or** use an odd/even strategy to stagger picking (`ft_gotto` / `ft_gotto_odd`).
* **Timing:** timestamps relative to simulation start (in ms). Busy-wait is avoided; sleeps use short intervals to keep precision.
* **Logging:** a dedicated **print mutex** serializes output (`<timestamp> <id> <action>`).
* **Cleanup:** on exit, all threads are joined and all mutexes destroyed (`freeing_machine.c`).

---

<a id="example-output"></a>

## 📊 Example Output

```
0 1 has taken a fork
0 1 has taken a fork
0 1 is eating
200 1 is sleeping
200 2 has taken a fork
200 2 has taken a fork
200 2 is eating
...
```

The first column is the **timestamp in ms** since the simulation started.

---

<a id="testing-debugging"></a>

## 🧪 Testing & Debugging

* **Valgrind (Linux):** check for leaks

  ```bash
  valgrind --leak-check=full --show-leak-kinds=all ./philo 5 800 200 200 3
  ```
* **Thread Sanitizer (Clang):** detect data races *(requires Makefile support)*

  ```bash
  CFLAGS="-fsanitize=thread -g" make re && ./philo 4 410 200 200
  ```
* **Helgrind (Valgrind):** analyze mutex usage

  ```bash
  valgrind --tool=helgrind ./philo 4 410 200 200
  ```

> Tip: ensure your Makefile passes `-pthread` for both compile and link stages.

---

<a id="make-targets"></a>

## 🧰 Make Targets

```text
make        # build philo
make clean  # remove object files
make fclean # clean + remove binary
make re     # full rebuild
```

---

<a id="troubleshooting"></a>

## 🧯 Troubleshooting

* **Immediate death messages**: your timer may drift; verify timestamp calc and polling intervals.
* **Interleaved/garbled logs**: guard all printing with a **print mutex**.
* **Deadlock/hang**: ensure a strict fork ordering or odd/even policy is enforced consistently.
* **Invalid arguments**: validate ranges (32-bit signed), duplicates, and numeric parsing before launching threads.

---

<a id="project-context"></a>

## 🏛️ Project Context

Part of the **École 42** Common Core. Focus areas:

* Concurrency with **pthread**
* Synchronization with **mutexes**
* Deterministic timing & monitoring
* Clean resource management and error handling
