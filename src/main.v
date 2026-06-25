module main

import os

fn main() {
	mut tracker := load()

	if os.args.len > 1 {
		println('Usage: expense_tracker [add|list|delete]')
		return
	}

	match os.args[1] {
		'add' {}
		'list' {
			for e in tracker.list() {
				println('${e.id}: ${e.amount} - ${e.category} (${e.description})')
			}
		}
		'delete' {}
		else {
			println('Unknown command: ${os.args[1]}')
		}
	}
}
