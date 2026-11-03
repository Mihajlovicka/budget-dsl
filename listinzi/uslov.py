def condition_active(condition, targets, month):
    if condition.__class__.__name__ == "GoalCompleteCondition":
        return targets[condition.target].is_complete
    return condition.fromMonth <= month <= condition.toMonth
