# AWS：查看上个月按服务汇总的费用，时间范围与筛选条件使用占位符
aws ce get-cost-and-usage \
  --time-period Start=<start-date>,End=<end-date> \
  --granularity MONTHLY \
  --metrics BlendedCost \
  --group-by Type=DIMENSION,Key=SERVICE \
  --region <region>

# AWS：激活成本分配标签，标签键使用占位符
aws ce update-cost-allocation-tags-status \
  --cost-allocation-tags-status '[{"TagKey":"<tag-key>","Status":"Active"}]' \
  --region <region>

# AWS：查看当前已激活的成本分配标签
aws ce list-cost-allocation-tags \
  --status Active \
  --region <region>

# AWS：查看节省计划的覆盖率与利用率
aws ce get-savings-plans-coverage \
  --time-period Start=<start-date>,End=<end-date> \
  --region <region>
