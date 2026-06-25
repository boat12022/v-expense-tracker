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
