# k-agent-retrieval

K1775 · 检索上下文组装 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

RAG 检索上下文预算组装器，按相关度降序贪心装箱文本块并严格遵守最大上下文令牌预算。

## 架构与安装

根门面 [`agent_retrieval.k`](agent_retrieval.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import agent_retrieval;`：

```sh
k add kense-labs/k-agent-retrieval --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](agent_retrieval.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：候选块得分、块令牌长度与上下文总预算共 24 组状态，保证已选块总令牌不超预算。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
