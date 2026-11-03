def rate(self, frm: str, to: str) -> Optional[Decimal]:
    if frm == to:
        return D(1)
    pending = [(frm, D(1))]
    visited = {frm}
    for currency, accumulated in pending:
        for (source, destination), rate in self._rates.items():
            if source != currency or destination in visited:
                continue
            combined = accumulated * rate
            if destination == to:
                return combined
            visited.add(destination)
            pending.append((destination, combined))
    return None
