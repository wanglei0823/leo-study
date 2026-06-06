#!/bin/bash
# OCR 英语课程截图，输出合并文本
# 用法: ocr-lesson.sh <截图目录路径>

set -e

SRC_DIR="${1:?请指定截图目录路径}"
WORK_DIR="$HOME/english_ocr"

rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR"

# 拷贝截图到无特殊字符路径
echo "📂 拷贝截图..."
find "$SRC_DIR" -type f \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" \) -print0 | sort -z | while IFS= read -r -d '' f; do
  idx=$(printf "%03d" $((++i)))
  ext="${f##*.}"
  cp "$f" "$WORK_DIR/${idx}.${ext}"
done

echo "🔍 OCR 识别中..."
for f in "$WORK_DIR"/*.png "$WORK_DIR"/*.jpg "$WORK_DIR"/*.jpeg; do
  [ -f "$f" ] || continue
  echo ""
  echo "===== $(basename "$f") ====="
  tesseract "$f" stdout -l eng 2>/dev/null
done

echo ""
echo "✅ OCR 完成"
