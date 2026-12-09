# AWS：用 Athena 查询 S3 里的 CloudTrail 日志需要先建表，查询示例按事件名称过滤
# 以下查询为示意，表名与存储桶使用占位符
aws athena start-query-execution \
  --query-string "SELECT eventname, count(*) FROM <cloudtrail-table> WHERE eventtime >= '2026-12-01' GROUP BY eventname ORDER BY count(*) DESC LIMIT 20" \
  --result-configuration OutputLocation=s3://<query-results-bucket>/ \
  --region <region>
