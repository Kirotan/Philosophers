# 🧠 Philosophers

**Dining Philosophers Problem** — A concurrency challenge solved with POSIX threads, developed as part of the 42 curriculum.
The goal is to implement a simulation where philosophers alternate between eating, sleeping, and thinking, without encountering deadlocks or race conditions.

---

## ✨ Overview

The **Dining Philosophers** problem illustrates synchronization issues in concurrent programming.
This implementation:

- Uses **POSIX threads** (`pthread`) for concurrency.
- Synchronizes shared resources using **mutexes**.
- Avoids deadlocks and data races.
- Follows strict timing rules for philosopher actions.

---

## 📑 Table of Contents

1. [Features](#-features)
2. [Directory Structure](#-directory-structure)
3. [Getting Started](#-getting-started)
4. [Usage](#-usage)
5. [Arguments](#-arguments)
6. [Project Context](#-project-context)

---

## ⚙️ Features

- Multiple philosophers eating, sleeping, and thinking in parallel.
- **Precise timing** with millisecond accuracy.
- Thread-safe operations with **mutexes**.
- No deadlocks, starvation, or undefined behavior.
- Configurable via command-line arguments.

---

## 🗂️ Directory Structure

```text
philo/
├── include/         # Header files (philo.h)
├── src/             # Source code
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
└── README.md
