🌐 **Language / 语言**

- [![English](https://img.shields.io/badge/lang-en-blue.svg)](#English)
- [![中文](https://img.shields.io/badge/lang-zh--CN-red.svg)](#Chinese)

---

# Chinese

在 `Tool/source.txt` 中每行填写一个图片或图片目录的路径。可用绝对路径或相对于 `Tool/` 的路径。空行和以 `#` 开头的注释会被忽略。请勿同时列出目录和其中的文件。

在 `Tool/` 下执行 `bash once.sh` 可依次完成以下步骤。也可单独运行各脚本，处理期间请保持路径列表不变。

1. `bash backup.sh` 在原件旁创建 `文件名.back` 或 `.目录名.back`。已有备份时停止。
2. `bash replace.sh` 从备份制作临时副本。所有图片换色成功后才写回原路径。
3. `bash clean.sh` 删除列表对应的备份。若换色失败，`once.sh` 会保留备份。请先核对原件，按需从备份恢复，再清理。

---

# English

List one image or image directory per line in `Tool/source.txt`. Use absolute paths or paths relative to `Tool/`. Blank lines and comments starting with `#` are ignored. Do not list both a directory and files inside it.

Run `bash once.sh` in `Tool/` to perform the steps below, or run each script separately. Keep the list unchanged until you finish.

1. `bash backup.sh` creates a sibling `filename.back` or `.directory.back` and stops if a backup already exists.
2. `bash replace.sh` converts temporary copies of the backups and writes them back only after all conversions succeed.
3. `bash clean.sh` deletes the listed backups. If conversion fails, `once.sh` keeps the backups. Check the originals and restore them as needed before cleanup.
