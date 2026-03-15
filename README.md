# Gleam Option 类型

## 简介

本 Demo 展示 Gleam 语言中 Option 类型的用法。

Option 类型表示一个值可能存在或不存在，解决了其他语言中 null/nil 引发的空指针问题。

## 基本原理

Option 类型有两个变体：
- `Some(value)` - 值存在
- `None` - 值不存在

这是 Gleam 避免 null 异常的核心机制。

## 启动和使用

### 运行环境

- Gleam 1.0+

### 运行

```bash
gleam run
```

## 教程

### 创建 Option

```gleam
let some_value = option.Some(42)
let no_value = option.None
```

### 使用模式匹配处理

```gleam
case some_value {
  Some(value) -> io.println("有值: " <> int.to_string(value))
  None -> io.println("无值")
}
```

### 常用操作

- `option.unwrap` - 获取值或默认值
- `option.map` - 转换 Some 值
- `option.flatten` - 展平嵌套 Option

## 关键代码详解

```gleam
import gleam/io
import gleam/int
import gleam/option

pub fn main() -> Nil {
  // 创建 Option
  let some_value = option.Some(42)
  let no_value = option.None

  // 使用 case 处理
  io.println(case some_value {
    option.Some(value) -> "有值: " <> int.to_string(value)
    option.None -> "无值"
  })

  // 使用 unwrap 获取值或默认值
  let unwrapped1 = option.unwrap(some_value, 0)
  let unwrapped2 = option.unwrap(no_value, 0)

  // 使用 map 转换
  let mapped = option.map(some_value, fn(x) { x * 2 })
}
```

## 总结

- Option 表示值可能存在或不存在
- `Some(value)` 表示有值，`None` 表示无值
- 强制处理"无值"的情况，避免空指针异常
- 是 Gleam 类型安全的重要组成部分
