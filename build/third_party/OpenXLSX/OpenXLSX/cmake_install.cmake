# Install script for directory: E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "C:/Program Files (x86)/MyExcelProject")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "Release")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/OpenXLSX/headers" TYPE FILE FILES "E:/Code/XExcel/build/third_party/OpenXLSX/OpenXLSX/OpenXLSX-Exports.hpp")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/OpenXLSX/headers" TYPE FILE FILES
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/IZipArchive.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLCell.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLCellIterator.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLCellRange.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLCellReference.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLCellValue.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLColor.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLColumn.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLCommandQuery.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLComments.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLConstants.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLContentTypes.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLDateTime.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLDocument.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLDrawing.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLException.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLFormula.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLIterator.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLMergeCells.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLProperties.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLRelationships.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLRow.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLRowData.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLSharedStrings.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLSheet.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLStyles.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLTables.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLWorkbook.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLXmlData.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLXmlFile.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLXmlParser.hpp"
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/headers/XLZipArchive.hpp"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/OpenXLSX" TYPE FILE FILES "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/OpenXLSX.hpp")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xlibx" OR NOT CMAKE_INSTALL_COMPONENT)
  if("${CMAKE_INSTALL_CONFIG_NAME}" MATCHES "^([Dd][Ee][Bb][Uu][Gg])$")
    file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib" TYPE STATIC_LIBRARY FILES "E:/Code/XExcel/build/output/Debug/OpenXLSXd.lib")
  elseif("${CMAKE_INSTALL_CONFIG_NAME}" MATCHES "^([Rr][Ee][Ll][Ee][Aa][Ss][Ee])$")
    file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib" TYPE STATIC_LIBRARY FILES "E:/Code/XExcel/build/output/Release/OpenXLSX.lib")
  elseif("${CMAKE_INSTALL_CONFIG_NAME}" MATCHES "^([Mm][Ii][Nn][Ss][Ii][Zz][Ee][Rr][Ee][Ll])$")
    file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib" TYPE STATIC_LIBRARY FILES "E:/Code/XExcel/build/output/MinSizeRel/OpenXLSX.lib")
  elseif("${CMAKE_INSTALL_CONFIG_NAME}" MATCHES "^([Rr][Ee][Ll][Ww][Ii][Tt][Hh][Dd][Ee][Bb][Ii][Nn][Ff][Oo])$")
    file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib" TYPE STATIC_LIBRARY FILES "E:/Code/XExcel/build/output/RelWithDebInfo/OpenXLSX.lib")
  endif()
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/OpenXLSX" TYPE FILE FILES
    "E:/Code/XExcel/third_party/OpenXLSX/OpenXLSX/OpenXLSXConfig.cmake"
    "E:/Code/XExcel/build/third_party/OpenXLSX/OpenXLSX/OpenXLSX/OpenXLSXConfigVersion.cmake"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  if(EXISTS "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/OpenXLSX/OpenXLSXTargets.cmake")
    file(DIFFERENT EXPORT_FILE_CHANGED FILES
         "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/OpenXLSX/OpenXLSXTargets.cmake"
         "E:/Code/XExcel/build/third_party/OpenXLSX/OpenXLSX/CMakeFiles/Export/lib/cmake/OpenXLSX/OpenXLSXTargets.cmake")
    if(EXPORT_FILE_CHANGED)
      file(GLOB OLD_CONFIG_FILES "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/OpenXLSX/OpenXLSXTargets-*.cmake")
      if(OLD_CONFIG_FILES)
        message(STATUS "Old export file \"$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/OpenXLSX/OpenXLSXTargets.cmake\" will be replaced.  Removing files [${OLD_CONFIG_FILES}].")
        file(REMOVE ${OLD_CONFIG_FILES})
      endif()
    endif()
  endif()
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/OpenXLSX" TYPE FILE FILES "E:/Code/XExcel/build/third_party/OpenXLSX/OpenXLSX/CMakeFiles/Export/lib/cmake/OpenXLSX/OpenXLSXTargets.cmake")
  if("${CMAKE_INSTALL_CONFIG_NAME}" MATCHES "^([Dd][Ee][Bb][Uu][Gg])$")
    file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/OpenXLSX" TYPE FILE FILES "E:/Code/XExcel/build/third_party/OpenXLSX/OpenXLSX/CMakeFiles/Export/lib/cmake/OpenXLSX/OpenXLSXTargets-debug.cmake")
  endif()
  if("${CMAKE_INSTALL_CONFIG_NAME}" MATCHES "^([Mm][Ii][Nn][Ss][Ii][Zz][Ee][Rr][Ee][Ll])$")
    file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/OpenXLSX" TYPE FILE FILES "E:/Code/XExcel/build/third_party/OpenXLSX/OpenXLSX/CMakeFiles/Export/lib/cmake/OpenXLSX/OpenXLSXTargets-minsizerel.cmake")
  endif()
  if("${CMAKE_INSTALL_CONFIG_NAME}" MATCHES "^([Rr][Ee][Ll][Ww][Ii][Tt][Hh][Dd][Ee][Bb][Ii][Nn][Ff][Oo])$")
    file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/OpenXLSX" TYPE FILE FILES "E:/Code/XExcel/build/third_party/OpenXLSX/OpenXLSX/CMakeFiles/Export/lib/cmake/OpenXLSX/OpenXLSXTargets-relwithdebinfo.cmake")
  endif()
  if("${CMAKE_INSTALL_CONFIG_NAME}" MATCHES "^([Rr][Ee][Ll][Ee][Aa][Ss][Ee])$")
    file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/OpenXLSX" TYPE FILE FILES "E:/Code/XExcel/build/third_party/OpenXLSX/OpenXLSX/CMakeFiles/Export/lib/cmake/OpenXLSX/OpenXLSXTargets-release.cmake")
  endif()
endif()

