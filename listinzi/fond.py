def _fund(self, name, kind, amount, currency, priority, sources):
    sources = sources or [self.default_account]
    funded = self._withdraw(amount, currency, sources, name, kind)
    if self.plan and priority in ("high", "must pay"):
        for cover in self.plan.coverShortfalls:
            if funded >= amount:
                break
            if (
                priority not in cover.priorities
                or cover.account in sources
            ):
                continue
            covered = self._withdraw(
                amount - funded,
                currency,
                [cover.account],
                name,
                kind,
            )
            if covered:
                self.warnings.append(
                    f"WARNING: {kind} '{name}' used {covered:.2f} {currency} from savings '{cover.account}'."
                )
                funded += covered
    if funded + D("0.00000001") < amount:
        level = "CRITICAL" if priority == "must pay" else "WARNING"
        self.warnings.append(
            f"{level}: {kind} '{name}' shortfall {amount - funded:.2f} {currency} (paid {funded:.2f}/{amount:.2f})."
        )
    return funded
