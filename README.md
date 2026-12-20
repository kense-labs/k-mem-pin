# k-mem-pin

K1014 · 固定地址缓冲 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

固定地址缓冲管理器，防止重叠或越界固定并拒绝在存在固定计数时迁移缓冲。

## 架构与安装

根门面 [`mem_pin.k`](mem_pin.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import mem_pin;`：

```sh
k add kense-labs/k-mem-pin --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](mem_pin.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：缓冲区上限 64、已有固定段与请求区间共 48 组固定/解固与迁移保护测试。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
