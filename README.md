# k-geometry-iges

K1833 · 曲面文件交换 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

IGES 曲面文件交换解析，验证 S/G/D/P/T 分段顺序、识别 128 (有理 B 样条曲面) 与 144 (裁剪曲面) 实体并拒绝非法类型或断尾。

## 架构与安装

根门面 [`geometry_iges.k`](geometry_iges.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geometry_iges;`：

```sh
k add kense-labs/k-geometry-iges --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](geometry_iges.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法曲面类型、缺失分段与不支持实体类型共 16 组 IGES 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
