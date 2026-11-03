def _withdraw(self, amount, currency, sources, name, kind):
    left = amount
    for source in sources:
        bag = self.accounts[source]
        account_currency = bag.currencies()[0]
        available = bag.get(account_currency)
        taken = min(
            left,
            self._convert(available, account_currency, currency),
        )
        if taken <= 0:
            continue
        debit = self._convert(taken, currency, account_currency)
        bag.set(account_currency, max(D(0), available - debit))
        self.transactions.append(
            dict(
                source=source,
                target=name,
                kind=kind,
                source_amount=debit,
                source_currency=account_currency,
                amount=taken,
                currency=currency,
            )
        )
        left -= taken
        if left <= D("0.00000001"):
            left = D(0)
            break
    return amount - left
