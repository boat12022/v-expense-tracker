module main

import os
import strconv
import time

fn main() {
	mut tracker := load()

	if os.args.len < 1 {
		println('Usage: expense_tracker [add|list|delete]')
		return
	}

	match os.args[1] {
		'add' {
			if os.args.len < 5 {
				println('Usage: expense_tracker add <amount> <category> <description>')
				return
			}

			amount := strconv.atof64(os.args[2]) or {
				println('Invalid amount: ${os.args[2]}')
				return
			}
			if amount <= 0 {
				println('Amount must be positive')
				return
			}

			category := os.args[3]
			description := os.args[4..].join(' ')
			new_id := tracker.next_id()

			tracker.add(Expense{
				id:          new_id
				amount:      amount
				category:    category
				description: description
				date:        time.now().ddmmy()
			})
			println('Added expense #${new_id}: ${amount} (${category})')
		}
		'list' {
			for e in tracker.list() {
				println('${e.id}: ${e.amount} - ${e.category} (${e.description})')
			}
		}
		'delete' {
			if os.args.len < 3 {
				println('Usage: expense_tracker delete <id>')
				return
			}
			id := strconv.atoi(os.args[2]) or {
				eprintln('Invalid id: ${os.args[2]}')
				return
			}
			if tracker.delete(id) {
				println('Deleted expense #${id}')
			} else {
				println('No expense found with id #${id}')
			}
		}
		else {
			println('Unknown command: ${os.args[1]}')
		}
	}

	tracker.save() or { eprintln('Failed to save: ${err}') }
}
