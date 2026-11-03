budget = load_budget(dsl_file)
transactions = read_transactions(actual)
result = compare(budget, transactions, month.date(), months)
