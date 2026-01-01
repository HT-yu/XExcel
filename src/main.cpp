#include <iostream>
#include <OpenXLSX/XLDocument.h>
#include <OpenXLSX/XLWorksheet.h>
#include <OpenXLSX/XLCell.h>

// 使用OpenXLSX的命名空间，简化代码
using namespace OpenXLSX;
using namespace std;

int main()
{
    try
    {
        // 1. 创建一个新的Excel文档
        XLDocument doc;
        doc.createNewDocument("test.xlsx");

        // 2. 获取工作表（默认Sheet1）
        auto wks = doc.workbook().worksheet("Sheet1");

        // 3. 写入单元格内容
        wks.cell("A1").setValue("Hello OpenXLSX!");
        wks.cell("A2").setValue(12345);
        wks.cell("A3").setValue(3.14159);
        wks.cell("A4").setValue(true);

        // 4. 保存并关闭文档
        doc.saveDocument();
        doc.closeDocument();

        cout << "✅ Excel文件创建成功！已写入内容，文件名为 test.xlsx" << endl;
    }
    catch (const exception& e)
    {
        cout << "❌ 出错了：" << e.what() << endl;
        return 1;
    }

    return 0;
}