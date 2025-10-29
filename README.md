# Dart 异步网络数据获取程序

这个程序演示了如何使用Dart进行异步网络请求，获取数据并保存到随机命名的.dart文件中。

## 功能特点

- 使用 `http` 包进行异步网络请求
- 生成随机文件名保存数据
- 包含错误处理机制
- 提供备选方案（当网络请求失败时生成示例数据）

## 代码结构

- `fetchAndSaveNetworkData(url, {directory})` - 主要异步函数，从指定URL获取数据并保存到随机命名的.dart文件
- `_generateRandomFileName()` - 生成10位随机字符串作为文件名
- `createAndSaveSampleData({directory})` - 当网络请求失败时的备选函数，生成示例数据

## 运行方法

```bash
dart run bin/main.dart
```

程序会尝试从网络获取数据，如果失败则会生成示例数据并保存到随机命名的.dart文件中。

## 依赖

- `http` - 用于进行HTTP请求
- 标准库: `dart:io`, `dart:math`

## 示例输出

程序成功运行后会创建一个随机命名的.dart文件，例如 `7qZIPEtJp4.dart`，其中包含从网络获取的数据或生成的示例数据。