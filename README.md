# CapsLock Enhanced v2.59

一个功能强大的 AutoHotkey 脚本，将 CapsLock 键转换为高效的导航和控制中心，同时提供双手鼠标控制功能。

## 🚀 主要功能

### 📌 CapsLock 键盘增强
- **光标导航**: CapsLock + ESDF 实现方向键功能
- **快速移动**: CapsLock + AG 实现 5 次快速移动
- **文本选择**: CapsLock + JLIK 实现 Shift+方向键选择
- **编辑操作**: CapsLock + ZXCV 实现撤销、剪切、复制、粘贴
- **行首行尾**: CapsLock + [ 行首，CapsLock + ' 行尾
- **其他功能**: 
  - CapsLock + R: 退格键
  - CapsLock + Space: 回车键
  - CapsLock + UN: 鼠标滚轮上下

### 🖱️ 双手鼠标控制

#### 右手鼠标控制 (RAlt + 键位)
- **移动控制**:
  - `RAlt + JKLI`: 快速鼠标移动 (75像素)
  - `RAlt + H;8,`: 精细鼠标移动 (10像素)
  - `RAlt + ;`: 与分号键组合实现大距离移动 (300像素)
- **点击操作**:
  - `RAlt + U/Space`: 左键点击和拖拽
  - `RAlt + O`: 右键点击
- **滚轮**: `RAlt + Y/N` 上下滚动
- **快捷键**: `RAlt + M/.` 复制粘贴, `RAlt + B` ESC

#### 左手鼠标控制 (LAlt + 键位)
- **移动控制**:
  - `LAlt + ESDF`: 快速鼠标移动
  - `LAlt + AGC3`: 精细鼠标移动
- **操作**: `LAlt + W/R` 左右键点击
- **滚轮**: `LAlt + T/B` 上下滚动
- **快捷键**: `LAlt + X/V` 复制粘贴, `LAlt + Z` ESC

### 🔄 Alt 功能恢复
- **CapsLock + LAlt + 任意键**: 恢复原始 Alt 组合键功能
- 保留重要系统功能: Alt+Tab, Alt+F4, Alt+` (Chrome 窗口切换)

### 🛡️ 安全特性
- **F12 紧急停止**: 立即停止所有鼠标移动定时器
- **管理员权限**: 自动请求管理员权限确保脚本正常工作
- **键位保护**: 防止意外触发 CapsLock 状态切换

## 🔧 安装与使用

### 系统要求
- Windows 操作系统
- [AutoHotkey](https://www.autohotkey.com/) v1.1+

### 安装步骤
1. 下载并安装 AutoHotkey
2. 下载 `CapsLockEnhanced_v2.59.ahk` 文件
3. 双击运行脚本，或右键选择"Compile Script"编译为 exe 文件
4. 脚本会自动请求管理员权限

### 开机自启动
1. 将脚本文件复制到 Windows 启动文件夹:
   ```
   Windows + R -> shell:startup
   ```
2. 或者将脚本添加到任务计划程序中

## ⌨️ 快捷键速查表

### CapsLock 组合键
| 组合键 | 功能 | 组合键 | 功能 |
|--------|------|--------|------|
| `CapsLock + E` | 上 ↑ | `CapsLock + I` | Shift+↑ |
| `CapsLock + S` | 左 ← | `CapsLock + J` | Shift+← |
| `CapsLock + D` | 下 ↓ | `CapsLock + K` | Shift+↓ |
| `CapsLock + F` | 右 → | `CapsLock + L` | Shift+→ |
| `CapsLock + A` | 左×5 | `CapsLock + [` | Home |
| `CapsLock + G` | 右×5 | `CapsLock + '` | End |
| `CapsLock + Z` | Ctrl+Z | `CapsLock + R` | Backspace |
| `CapsLock + X` | Ctrl+X | `CapsLock + Space` | Enter |
| `CapsLock + C` | Ctrl+C | `CapsLock + U` | 滚轮↑ |
| `CapsLock + V` | Ctrl+V | `CapsLock + N` | 滚轮↓ |

### 右手鼠标 (RAlt + 键位)
| 组合键 | 功能 | 组合键 | 功能 |
|--------|------|--------|------|
| `RAlt + I` | 鼠标↑ | `RAlt + 8` | 精细↑ |
| `RAlt + J` | 鼠标← | `RAlt + H` | 精细← |
| `RAlt + K` | 鼠标↓ | `RAlt + ,` | 精细↓ |
| `RAlt + L` | 鼠标→ | `RAlt + ;` | 精细→ |
| `RAlt + U` | 左键 | `RAlt + O` | 右键 |
| `RAlt + Y` | 滚轮↑ | `RAlt + N` | 滚轮↓ |
| `RAlt + M` | 复制 | `RAlt + .` | 粘贴 |

## 🛠️ 自定义配置

### 修改移动距离
在脚本中查找以下数值进行调整:
- 快速移动: `75` 像素
- 精细移动: `10` 像素  
- 大距离移动: `300` 像素

### 修改延迟设置
- 连续移动启动延迟: `180` ms
- 连续移动间隔: `13` ms

## ❗ 注意事项

1. **权限要求**: 脚本需要管理员权限才能在某些应用程序中正常工作
2. **F12 紧急停止**: 如果鼠标移动失控，立即按 F12 键停止所有移动
3. **应用兼容性**: 某些全屏游戏或安全软件可能会阻止脚本运行
4. **键位冲突**: 如果发现与其他软件快捷键冲突，可以修改脚本中的键位定义

## 🐛 故障排除

### 常见问题
- **脚本无效**: 确保以管理员权限运行
- **部分应用无效**: 某些应用程序需要管理员权限
- **鼠标移动失控**: 按 F12 键立即停止所有移动

### 联系支持
如果遇到问题，请在 GitHub Issues 中提交问题报告。

## 📝 版本历史

### v2.59
- 修复了 Alt 功能恢复机制
- 优化了鼠标控制的稳定性
- 增加了安全检查和错误处理

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 🤝 贡献

欢迎提交 Pull Request 和 Issue！

---

**⚡ 提示**: 建议在使用前先在安全环境中测试脚本功能，熟悉各种快捷键后再在日常工作中使用。