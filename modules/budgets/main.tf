resource "aws_budgets_budget" "monthly_cost" {
  name = "${var.project_name}-budget"
  budget_type = "COST"
  limit_amount = var.budget_amount
  limit_unit = "USD"
  time_unit = "MONTHLY"

  notification {
    comparison_operator = "GREATER_THAN"
    threshold           = 80
    threshold_type      = "PERCENTAGE"
    notification_type   = "ACTUAL"
    subscriber_email_addresses = [var.budget_email]
  }

  notification {
    comparison_operator = "GREATER_THAN"
    threshold      = 100
    threshold_type = "PERCENTAGE"
    notification_type = "ACTUAL"
    subscriber_email_addresses = [var.budget_email]
  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-budget"
  })
}