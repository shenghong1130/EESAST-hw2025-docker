# Add your commands here
# 构建Docker镜像
docker build -t cpp-compiler:latest -f hw_vol/Dockerfile .

# 创建用于存放编译结果的目录
mkdir -p ./build

# 编译并运行加法程序（挂载本地目录）
echo "编译和运行加法程序:"
docker run --rm \
  -v $(pwd)/src:/app/src \  # /app：Dockerfile里设置的工作目录
  -v $(pwd)/build:/app/build \
  cpp-compiler:latest \
  bash -c "g++ -o /app/build/add /app/src/add.cpp && /app/build/add 5 3"  # 这里使用g++进行编译
                                                                          # -c：告诉bash执行后面引号中的命令字符串
                                                                          # -o /app/build/add：指定输出文件路径（编译后的可执行文件）
                                                                          # /app/src/add.cpp：源代码文件路径

# 编译并运行乘法程序（挂载本地目录）
echo "编译和运行乘法程序:"
docker run --rm \
  -v $(pwd)/src:/app/src \
  -v $(pwd)/build:/app/build \
  cpp-compiler:latest \
  bash -c "g++ -o /app/build/mul /app/src/mul.cpp && /app/build/mul 5 3"  # &&：只有前一个命令成功执行，才执行后面的命令

# 查看编译生成的文件
echo "编译生成的文件:"
ls -la ./build/

# 运行编译好的程序（直接从宿主机运行）
echo "从宿主机运行编译好的程序:"
./build/add 10 4
./build/mul 10 4