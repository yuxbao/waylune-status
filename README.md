# Waylune 服务状态

[打开 Vercel 状态页](https://waylune-status.vercel.app)

[Upptime](https://github.com/upptime/upptime) 通过 GitHub Actions 每 5 分钟从站外检查 Waylune 首页、中文规划器入口、登录页和认证服务。认证探测还要求 API 返回 `available: true`。故障及恢复记录在本仓库的 Issues 中，每 6 小时保存一次延迟样本并更新可用率与响应时间汇总。各监控项的详情页会从探测历史绘制延迟趋势。GitHub 的定时运行可能延迟。

探测皆为匿名 GET，覆盖范围到页面和认证服务入口为止。模型余额、行程生成、地图和外部数据源需要单独的端到端探测。

状态页由 Vercel 托管，通过本公开仓库读取状态和历史。每次修改状态页配置后，在仓库根目录运行 `./scripts/build-status.sh`，再运行：

```sh
vercel deploy site/__sapper__/export --prod --yes --scope ethanbaos-projects --project waylune-status
```

探测和状态变化会独立更新数据，无需重新部署。
