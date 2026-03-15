import gleam/io
import gleam/int
import gleam/option

pub fn main() -> Nil {
  // Option 类型表示值可能存在或不存在
  // Some(value) 表示有值，None 表示无值

  // 创建 Option - 使用内置语法
  let some_value = option.Some(42)
  let no_value = option.None

  // 使用 case 处理
  io.println(case some_value {
    option.Some(value) -> "有值: " <> int.to_string(value)
    option.None -> "无值"
  })

  io.println(case no_value {
    option.Some(value) -> "有值: " <> int.to_string(value)
    option.None -> "无值"
  })

  // 使用 unwrap 获取值或默认值
  let unwrapped1 = option.unwrap(some_value, 0)
  let unwrapped2 = option.unwrap(no_value, 0)
  io.println("unwrap some: " <> int.to_string(unwrapped1))
  io.println("unwrap none: " <> int.to_string(unwrapped2))

  // 使用 map 转换
  let mapped = option.map(some_value, fn(x) { x * 2 })
  io.println(case mapped {
    option.Some(v) -> "map 后: " <> int.to_string(v)
    option.None -> "无值"
  })

  // 使用 flatten 处理嵌套
  let nested = option.Some(option.Some(100))
  let flattened = option.flatten(nested)
  io.println(case flattened {
    option.Some(v) -> "flatten: " <> int.to_string(v)
    option.None -> "无值"
  })

  io.println("=== Demo 完成 ===")
}
