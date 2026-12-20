# k-embedded-firmware

K1156 · 固件版本清单 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

固件版本清单读取器，校验主次修订号非负并强制防回滚安全计数不低于硬件熔丝最低版本。

## 架构与安装

根门面 [`embedded_firmware.k`](embedded_firmware.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import embedded_firmware;`：

```sh
k add kense-labs/k-embedded-firmware --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](embedded_firmware.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：主次版本与安全计数器跨防回滚阈值共 36 组固件清单校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
