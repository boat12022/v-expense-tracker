module main

import json
import os

const data_file = 'expenses.json'

fn (t Tracker) save() ! {
	content := json.encode(t.expenses)
	os.write_file(data_file, content)!
}

fn load() Tracker {
	if !os.exists(data_file) {
		return Tracker{}
	}
	content := os.read_file(data_file) or { return Tracker{} }
	expenses := json.decode([]Expense, content) or { return Tracker{} }
	return Tracker{
		expenses: expenses
	}
}
