# Antigravity 新会话中文标题补丁

适用于 Google Antigravity Windows 桌面端。官方客户端现已原生支持简体中文界面，本工具不再修改前端界面或 `app.asar`，仅针对后端 `language_server.exe` 硬编码英文会话标题提示词的问题提供轻量化修复（纯 Python 标准库，无第三方依赖）。

---

## 功能说明

1. **新会话默认简体中文标题**
   - 新会话标题由后端 `language_server.exe` 内置英文提示词生成。脚本通过等长字节替换将该提示词改为输出 4~12 字简体中文标题，不改变可执行文件结构与大小。

2. **运行时替换与自动备份还原**
   - 写入补丁前会自动将原版 `language_server.exe` 备份到 `backups/`。
   - 若客户端正在运行，会利用 Windows NTFS 允许重命名运行中可执行文件的特性完成替换，重启客户端后生效。
   - 执行还原时可从 `backups/` 恢复官方原版 `language_server.exe`，并自动暂停后台自动恢复。

3. **更新后自动恢复（可选）**
   - 基于 Windows `ReadDirectoryChangesW` 文件系统事件通知实现零轮询监听：仅在 `language_server.exe` 被官方更新覆盖时被系统内核唤醒并重新写入补丁，平时处于阻塞休眠状态。

---

## 环境要求

- Windows 10 / 11
- Python 3.8 及以上版本

---

## 使用方法

### 1. 安装补丁
双击运行根目录下的 **`安装补丁.bat`**，或执行命令：

```powershell
python src\apply_patch.py --apply
```

完成后重启 Antigravity 客户端，新创建的会话将默认使用简体中文标题。

### 2. 开启更新后自动恢复（可选）
- **文件事件监听自启**：双击运行 **`开启自动恢复.bat`**（或执行 `python src\apply_patch.py --enable-auto-heal`）。关闭可执行 `python src\apply_patch.py --disable-auto-heal`。
- **单次检查模式**：也可不使用后台监听，在需要时调用：
  ```powershell
  python "path\to\src\apply_patch.py" --auto-heal --quiet
  ```

### 3. 检查状态与还原原版
- **检查状态**：双击 **`检查状态.bat`**（或执行 `python src\apply_patch.py --status`）。
- **还原原版**：双击 **`还原原版.bat`**（或执行 `python src\apply_patch.py --restore`），从 `backups/` 恢复原版 `language_server.exe`。

---

## 目录结构

```text
antigravity-zh-patch/
├── src/
│   └── apply_patch.py    # 标题提示词替换、备份还原与更新监听脚本
├── 安装补丁.bat
├── 开启自动恢复.bat
├── 检查状态.bat
├── 还原原版.bat
├── LICENSE
└── README.md
```

---

## 开源协议

本项目采用 [MIT License](LICENSE) 协议开源。
