def _contribute(self, target):
    schedule = target.extra["schedule_decl"]
    count = occurrence_count(schedule, self.month, self.start)
    payment = target.extra["payment"]
    if payment:
        amount = self._payment_amount(payment.spec, target)
    else:
        occurrences = remaining_occurrences(
            schedule, self.month, self.start
        )
        if not occurrences:
            if not target.extra.get("missingPaymentNotice"):
                self.warnings.append(
                    f"WARNING: {target.kind} '{target.name}' "
                    "needs a payment, plan allocation "
                    "or schedule deadline."
                )
                target.extra["missingPaymentNotice"] = True
            return
        amount = target.remaining * D(count) / D(occurrences)
    self._pay_target(target, round_money(amount))
