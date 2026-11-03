def render_html(result: SimulationResult, full_log: bool = False) -> str:
    "Render simulation results as user reports."
    env = Environment(
        loader=FileSystemLoader(str(TEMPLATES_DIR)),
        autoescape=select_autoescape(["html"]),
    )
    template = env.get_template("report.html")
    return template.render(
        result=result,
        expense_summary=expense_summary(result),
        first=result.months[0],
        last=result.months[-1],
        month_notes=compute_month_notes(result),
        progress_bar=progress_bar,
        goal_completion_month=result.goal_completion_month,
        goal_completion_planned_month=result.goal_completion_planned_month,
        debt_payoff_month=result.debt_payoff_month,
        full_log=full_log,
        summary=compute_summary(result),
        chart_data_json=json.dumps(compute_chart_data(result)),
    )
