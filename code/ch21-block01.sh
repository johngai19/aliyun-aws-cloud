# AWS：创建一份月度成本预算，预算金额使用占位符，告警阈值为实际费用的 80% 与 100%
aws budgets create-budget \
  --account-id <account-id> \
  --budget '{"BudgetName":"<budget-name>","BudgetLimit":{"Amount":"<amount>","Unit":"USD"},"TimeUnit":"MONTHLY","BudgetType":"COST"}' \
  --notifications-with-subscribers '[{"Notification":{"NotificationType":"ACTUAL","ComparisonOperator":"GREATER_THAN","Threshold":80},"Subscribers":[{"SubscriptionType":"EMAIL","Address":"<email>"}]},{"Notification":{"NotificationType":"ACTUAL","ComparisonOperator":"GREATER_THAN","Threshold":100},"Subscribers":[{"SubscriptionType":"EMAIL","Address":"<email>"}]}]' \
  --region <region>
