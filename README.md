# k-vcs-diff

K0923 · 行级差异 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

行级差异计算引擎，基于最长公共子序列（LCS）动态规划计算两版本行序列的相同行、新增行与删除行数量。

## 架构与安装

根门面 [`vcs_diff.k`](vcs_diff.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vcs_diff;`：

```sh
k add kense-labs/k-vcs-diff --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](vcs_diff.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：长度 0..3 行 ID 序列组合共 32 组行级差异比对。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
