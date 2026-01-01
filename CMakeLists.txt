# ===================== 必选基础配置 (顺序不能乱，CMake核心规范) =====================
# 最低CMake版本要求，OpenXLSX要求≥3.15，这里写3.20兼容更多VS版本
cmake_minimum_required(VERSION 3.20 FATAL_ERROR)

# 你的项目名称，可自定义修改，比如改成你的项目名
project(MyExcelProject
        VERSION 1.0.0
        LANGUAGES CXX) # 只编译C++，去掉C语言编译，提速

# 核心必须：指定C++17标准，OpenXLSX强依赖C++17特性(std::filesystem等)，缺一不可
# 设置为 REQUIRED 表示强制开启，不支持C++17则直接报错
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF) # 关闭编译器扩展，跨平台兼容性更好

# ===================== OpenXLSX 核心配置 =====================
# 引入OpenXLSX源码子目录，CMake会自动编译该库，生成OpenXLSX目标
# 路径：你的项目根目录/third_party/OpenXLSX （和你之前的目录结构一致）
add_subdirectory(third_party/OpenXLSX)

# ===================== 你的项目源码配置 =====================
# 1. 指定你的项目源码文件
# 方式① 单文件（你原来的写法，只有main.cpp）
add_executable(${PROJECT_NAME} src/main.cpp)

# 方式② 多文件写法【可选，按需启用】：如果你的项目有多个cpp文件，把下面注释打开，删上面的方式①
# file(GLOB_RECURSE PROJECT_SRC_FILES "src/*.cpp" "src/*.h")
# add_executable(${PROJECT_NAME} ${PROJECT_SRC_FILES})

# ===================== 链接+头文件 核心配置 =====================
# 核心：链接OpenXLSX库到你的项目，PRIVATE表示该依赖只给当前项目用
target_link_libraries(${PROJECT_NAME} PRIVATE OpenXLSX)

# ✅ 优化点：无需手动写OpenXLSX的头文件路径！
# 因为add_subdirectory引入后，OpenXLSX的CMake已经自动导出了头文件路径，这句可以直接删除，不会报错
# target_include_directories(MyExcelProject PRIVATE third_party/OpenXLSX/include)

# ===================== Windows平台专属优化配置 (重中之重，必加，避坑核心) =====================
# 适配Windows的VS编译器，解决中文乱码、编译警告、Debug/Release兼容问题
if(MSVC)
    # 1. 解决VS编译时的中文输出/中文路径乱码问题
    add_compile_options("$<$<C_COMPILER_ID:MSVC>:/utf-8>")
    add_compile_options("$<$<CXX_COMPILER_ID:MSVC>:/utf-8>")
    
    # 2. 禁用VS的一堆无用警告(比如C4996、C4267)，编译日志更干净
    target_compile_options(${PROJECT_NAME} PRIVATE /W3 /WX- /wd4996 /wd4267)
    
    # 3. 自动生成pdb调试文件，Debug模式下能正常断点调试
    set_target_properties(${PROJECT_NAME} PROPERTIES COMPILE_PDB_NAME ${PROJECT_NAME})
    set_target_properties(${PROJECT_NAME} PROPERTIES COMPILE_PDB_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
    
    # 4. 编译结果统一输出到 build/bin 目录，Debug/Release分开，方便找exe文件
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_DEBUG ${CMAKE_BINARY_DIR}/bin/Debug)
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_RELEASE ${CMAKE_BINARY_DIR}/bin/Release)
endif()

# ===================== 可选：设置编译输出的exe名称 =====================
# 如果你想自定义exe文件名，比如叫 ExcelTool.exe，打开下面注释即可
# set_target_properties(${PROJECT_NAME} PROPERTIES OUTPUT_NAME "ExcelTool")