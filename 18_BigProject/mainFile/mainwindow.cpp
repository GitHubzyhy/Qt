#include "mainwindow.h"
#include "ui_mainwindow.h"

#include "submodular1.h"
#include "submodular2.h"

MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent)
    , ui(new Ui::MainWindow)
{
    ui->setupUi(this);

    connect(ui->btnAdd, &QPushButton::clicked,
            this, [this]
    {
        ui->lbOperator->setText("+");

        Submodular1 submodular1;
        int ans = submodular1.add(ui->spinBox1->text().toInt(), ui->spinBox2->text().toInt());
        ui->lbAns->setText(QString::number(ans));
    });

    connect(ui->btnSubtraction, &QPushButton::clicked,
            this, [this]
    {
        ui->lbOperator->setText("-");

        Submodular2 submodular2;
        int ans = submodular2.subtraction(ui->spinBox1->text().toInt(), ui->spinBox2->text().toInt());
        ui->lbAns->setText(QString::number(ans));
    });
}

MainWindow::~MainWindow()
{
    delete ui;
}
