import argparse
import os
import sys

from compiler import Assembler, SimpleCompiler
from formatter import format_raw


def main():
    parser = argparse.ArgumentParser(
        description="Simple Compiler - C / ASM Compiler"
    )

    parser.add_argument(
        "input",
        help="Input source file (.c or .asm)"
    )

    args = parser.parse_args()

    input_file = args.input

    # 检查文件是否存在
    if not os.path.isfile(input_file):
        print(f"File does not exist: {input_file}", file=sys.stderr)
        sys.exit(1)

    # 获取文件名和扩展名
    filename = os.path.basename(input_file)
    name, ext = os.path.splitext(filename)
    ext = ext.lower()

    # 检查文件类型
    if ext not in (".c", ".asm"):
        print(f"Wrong FileType: {ext}", file=sys.stderr)
        sys.exit(1)

    # 创建输出目录
    output_dir = f"output_{name}"
    os.makedirs(output_dir, exist_ok=True)

    asm_file = os.path.join(output_dir, "output.asm")
    raw_file = os.path.join(output_dir, "output.raw")

    # 读取源文件
    with open(input_file, "r", encoding="utf-8") as f:
        source = f.read()

    # C -> ASM
    if ext == ".c":
        print(f"[Compiler] Compiling C: {input_file}")

        compiler = SimpleCompiler()
        asm = compiler.compile(source)

        with open(asm_file, "w", encoding="utf-8") as f:
            f.write("\n".join(asm))

    # ASM -> ASM
    else:
        print(f"[Assembler] Assembling: {input_file}")

        asm = source.splitlines()

        with open(asm_file, "w", encoding="utf-8") as f:
            f.write(source)

    # ASM -> RAW
    print("[Assembler] Generating RAW...")

    assembler = Assembler()
    raw_out = assembler.assemble(asm)

    with open(raw_file, "w", encoding="utf-8") as f:
        f.write(raw_out)

    # 格式化 RAW
    format_raw(input_file=raw_file,
               output_file=os.path.join(output_dir, "output.bin"))

    print()
    print("Done.")
    print(f"ASM: {asm_file}")
    print(f"RAW: {raw_file}")


if __name__ == "__main__":
    main()