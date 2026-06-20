

# Management Systems CLI Tools

A collection of lightweight, terminal-based CRUD applications written in Bash. These scripts use standard Linux text-processing tools (`grep`, `sed`, `printf`) to manage record data stored in flat-file databases.

## 🛠️ Scripts Overview

### 1. `p1.sh` - Contact Management System (Multiline Format)

Manages contacts stored across multiple lines per record.

* **Database Format:**
```text
id: 101
name: Alice Smith
birth date: 1990-01-01
address: 123 Main St

```


* **Key Features:** Sequential block reading via `grep -A3`, and targeted multiline deletion/modification using `sed` block addressing (`/,+3d`).

### 2. `p2.sh` - Contact Management System (Delimited Format)

Manages contacts stored in a single-line, pipe-delimited database.

* **Database Format:** `<id>|<name>|<birth_date>|<address>`
* **Key Features:** Fast single-line querying, regular expression matching, and inline replacement via `sed -E`.

### 3. `p3.sh` - Book Management System (Delimited Format)

Manages inventory records for books using a pipe-delimited layout.

* **Database Format:** `<isbn>|<title>|<stocks>`
* **Key Features:** Includes an exclusive `del_stock_by_isbn` function to quickly reset inventory levels (`stocks = 0`) without wiping the entire record.

---

## 🚀 Getting Started

### Prerequisites

* A Linux/Unix-like environment or Git Bash on Windows.
* GNU `sed` and `grep` installed.

### Execution

1. Make the target script executable:
```bash
chmod +x p1.sh p2.sh p3.sh

```


2. Create an empty data file to act as your database:
```bash
touch database.txt

```


3. Run the interactive shell wizard:
```bash
./p1.sh

```

---


## 📝 Features & Menu Navigation

All scripts run an interactive menu loop with standard safety mechanisms (e.g., preventing duplicate primary keys, verifying data file existence, and validating empty inputs).

| Option | `p1.sh` / `p2.sh` Feature | `p3.sh` Feature |
| --- | --- | --- |
| **1** | Query contact by ID (or print all if missing) | Query book by ISBN (or print all if missing) |
| **2** | Create a new contact record | Create a new book record |
| **3** | Update contact name by ID | Reset book stock to `0` by ISBN |
| **4** | Delete entire contact record by ID | Update book title by ISBN |
| **5** | Exit System | Delete entire book record by ISBN |
| **6** | — | Exit System |