module main

struct Tracker {
mut:
	expenses []Expense
}

fn (mut t Tracker) add(e Expense) {
	t.expenses << e
}

fn (mut t Tracker) list() []Expense {
	return t.expenses
}

fn (mut t Tracker) delete(id int) bool {
	for i, expense in t.expenses {
		if expense.id == id {
			t.expenses.delete(i)
			return true
		}
	}
	return false
}

fn (mut t Tracker) next_id() int {
	mut max_id := 0
	for expense in t.expenses {
		if expense.id > max_id {
			max_id = expense.id
		}
	}
	return max_id + 1
}
