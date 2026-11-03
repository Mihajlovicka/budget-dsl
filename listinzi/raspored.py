def occurrence_count(
    schedule, month_index: int, simulation_start_date: date
) -> int:
    if schedule is None:
        return 1
    simulation_start_date = _parse_date(simulation_start_date)
    month_start, month_end = _month_window(
        simulation_start_date, month_index
    )
    return len(
        schedule_occurrences(
            schedule,
            simulation_start_date,
            month_start=month_start,
            month_end=month_end,
        )
    )
