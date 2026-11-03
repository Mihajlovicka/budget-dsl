def __add__(self, other: "Money") -> "Money":

    if other.currency != self.currency:
        raise ValueError(
            f"Cannot add {self.currency} and {other.currency} directly; "
            f"use an ExchangeRateTable to convert first."
        )
    return Money(self.value + other.value, self.currency)
