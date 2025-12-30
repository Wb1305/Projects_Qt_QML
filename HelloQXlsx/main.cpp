
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QDebug>
#include <QDir>
#include <QVariant>
#include <QtCore>
#include <QtGlobal>
#include <iostream>


#include "QXlsx/header/xlsxdocument.h"
#include "QXlsx/header/xlsxworkbook.h"

using namespace QXlsx;

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // QQmlApplicationEngine engine;
    // QObject::connect(
    //     &engine,
    //     &QQmlApplicationEngine::objectCreationFailed,
    //     &app,
    //     []() { QCoreApplication::exit(-1); },
    //     Qt::QueuedConnection);
    // engine.loadFromModule("HelloQXlsx", "Main");

    // return app.exec();


    //===================
    QString timestamp = "2025-04-03 15:47:12";

    // Tạo file Excel
    QXlsx::Document xlsx;

    // ===== Sheet: GeneralCPU =====
    xlsx.addSheet("GeneralCPU");
    xlsx.selectSheet("GeneralCPU");
    xlsx.write("A1", "Timestamp");
    xlsx.write("B1", "CPUUtilization");
    xlsx.write("C1", "CPUTemperature");
    xlsx.write("D1", "CPUFrequency");
    xlsx.write("E1", "CPUFrequencyPercent");

    xlsx.write("A2", timestamp);
    xlsx.write("B2", 30);
    xlsx.write("C2", 30);
    xlsx.write("D2", 3000);
    xlsx.write("E2", 30);

    // ===== Sheet: CoresCPU =====
    xlsx.addSheet("CoresCPU");
    xlsx.selectSheet("CoresCPU");
    xlsx.write("A1", "Timestamp");
    xlsx.write("B1", "Core");
    xlsx.write("C1", "CPUUtilization");
    xlsx.write("D1", "CPUTemperature");
    xlsx.write("E1", "CPUFrequency");

    for (int i = 0; i < 8; ++i) {
        int row = i + 2;
        xlsx.write(row, 1, timestamp);
        xlsx.write(row, 2, i);
        xlsx.write(row, 3, 30);
        xlsx.write(row, 4, 30);
        xlsx.write(row, 5, 3000);
    }

    // ===== Sheet: Memory =====
    xlsx.addSheet("Memory");
    xlsx.selectSheet("Memory");
    xlsx.write("A1", "Timestamp");
    xlsx.write("B1", "RAMUsage");
    xlsx.write("C1", "RAMPercent");
    xlsx.write("D1", "SWAPUsage");
    xlsx.write("E1", "SWAPPercent");
    xlsx.write("F1", "MaxRAM");
    xlsx.write("G1", "MaxSWAP");

    xlsx.write("A2", timestamp);
    xlsx.write("B2", 12345);
    xlsx.write("C2", 15);
    xlsx.write("D2", 0);
    xlsx.write("E2", 0);
    xlsx.write("F2", 16000);
    xlsx.write("G2", 4000);

    // ===== Sheet: Processes =====
    xlsx.addSheet("Processes");
    xlsx.selectSheet("Processes");
    xlsx.write("A1", "Timestamp");
    xlsx.write("B1", "PID");
    xlsx.write("C1", "User");
    xlsx.write("D1", "PName");
    xlsx.write("E1", "PCPUUsagePercent");
    xlsx.write("F1", "PMEMUsageMB");
    xlsx.write("G1", "PMEMUsagePercent");

    xlsx.write("A2", timestamp);
    xlsx.write("B2", 123);
    xlsx.write("C2", "user");
    xlsx.write("D2", "chrome");
    xlsx.write("E2", 15);
    xlsx.write("F2", 12345);
    xlsx.write("G2", 10);

    xlsx.write("A3", timestamp);
    xlsx.write("B3", 456);
    xlsx.write("C3", "user");
    xlsx.write("D3", "VLC");
    xlsx.write("E3", 15);
    xlsx.write("F3", 12345);
    xlsx.write("G3", 10);

    // ===== Save File =====
    xlsx.saveAs("SystemStats.xlsx");


    // int row = 1;
    // int col = 1; //

    // // xlsxW.write("A1", "Hello Qt!"); // write "Hello Qt!" to cell(A,1). it's shared string.
    // QVariant writeValue = QString("Hello Qt!");
    // xlsxW.write(row, col, writeValue);

    // if (xlsxW.saveAs("Test.xlsx")) // save the document as 'Test.xlsx'
    // {
    //     qDebug() << "[debug] success to write xlsx file";
    // } else {
    //     qDebug() << "[debug][error] failed to write xlsx file";
    //     exit(-1);
    // }

    // qDebug() << "[debug] current directory is " << QDir::currentPath();

    // //--------------------------------------
    // // [2] Reading excel file(*.xlsx)

    // Document xlsxR("Test.xlsx");
    // if (xlsxR.load()) // load excel file
    // {
    //     qDebug() << "[debug] success to load xlsx file.";

    //     Cell *cell = xlsxR.cellAt(row, col); // get cell pointer.
    //     if (cell != NULL) {
    //         QVariant var =
    //             cell->readValue(); // read cell value (number(double), QDateTime, QString ...)
    //         qDebug() << "[debug] cell(1,1) is " << var; // Display value. It is 'Hello Qt!'.
    //     } else {
    //         qDebug() << "[debug][error] cell(1,1) is not set.";
    //         exit(-2);
    //     }
    // } else {
    //     qDebug() << "[debug][error] failed to load xlsx file.";
    // }

    return 0;
}
