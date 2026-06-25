# Expense Tracker

A simple command-line expense tracker written in [V](https://vlang.io/). Expenses are stored locally in a JSON file (`expenses.json`).

## Features

- Add expenses with an amount, category, and description
- List all recorded expenses
- Delete an expense by its ID
- Automatic, persistent storage in `expenses.json`

## Requirements

- The [V compiler](https://vlang.io/) installed and available on your `PATH`

## Building

```sh
v src -o expense_tracker
```

This produces an `expense_tracker` executable. You can also run the project directly without building:

```sh
v run src
```

## Usage

```
expense_tracker [add|list|delete]
```

### Add an expense

```sh
expense_tracker add <amount> <category> <description>
```

The amount must be a positive number. The description can contain multiple words. The current date is recorded automatically.

```sh
expense_tracker add 6000 rent june rent
# Added expense #1: 6000 (rent)
```

### List expenses

```sh
expense_tracker list
# 1: 6000 - rent (june rent)
# 2: 499 - bill (phone bill)
```

### Delete an expense

```sh
expense_tracker delete <id>
```

```sh
expense_tracker delete 1
# Deleted expense #1
```

## Data storage

Expenses are persisted to `expenses.json` in the working directory. The file is created automatically the first time you add an expense and is read on every run. Each entry has the following shape:

```json
{ "id": 1, "amount": 6000, "category": "rent", "description": "june rent", "date": "26.06.2026" }
```

## Project structure

| File             | Purpose                                            |
| ---------------- | -------------------------------------------------- |
| `src/main.v`     | CLI entry point and command parsing                |
| `src/expense.v`  | `Expense` struct definition                        |
| `src/tracker.v`  | In-memory expense operations (add/list/delete/id)  |
| `src/storage.v`  | JSON load/save to `expenses.json`                  |

## License

No Licence 😝
