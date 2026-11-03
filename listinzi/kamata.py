def accrue_interest(target, active=True):
    """Accrue monthly interest before payments are allocated."""
    start = target.extra["balance"]
    interest = (
        round_money(start * target.extra["monthlyRate"])
        if active
        else Decimal(0)
    )
    target.extra.update(
        balanceStart=start,
        interestThisMonth=interest,
        paidThisMonth=Decimal(0),
    )
    target.extra["balance"] += interest
    target.extra["totalInterestAccrued"] += interest
    target.current = target.target - target.extra["balance"]
