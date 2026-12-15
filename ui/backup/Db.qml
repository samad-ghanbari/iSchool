pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Fusion
import QtQuick.Layouts

import "./../public" as DialogBox

Page {
    id: backupDbId
    required property StackView appStackView;

    background: Rectangle{anchors.fill: parent; color: "ghostwhite"}

    ColumnLayout
    {
        anchors.fill: parent

        Text {
            Layout.fillWidth: true
            Layout.preferredHeight: 64
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: "بکاپ‌گیری از دیتابیس"
            font.family: "Kalameh"
            font.pixelSize: 24
            font.bold: true
            color: "darkcyan"
            style: Text.Outline
            styleColor: "white"
        }

        Image {
            id: backupImage
            source: "qrc:/assets/images/db.png"
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredWidth: 128
            Layout.preferredHeight: 128

        }
        Item
        {
            Layout.fillWidth: true
            Layout.preferredHeight: 20
        }
        Text {
            Layout.fillWidth: true
            Layout.preferredHeight: 64
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: "برای تهیه نسخه پشتیبان از پایگاه داده، لطفاً برنامه را با دسترسی Administrator اجرا کنید."
            font.family: "Kalameh"
            font.pixelSize: 20
            font.bold: true
            color: "darkcyan"
            style: Text.Outline
            styleColor: "white"
        }
        Item
        {
            Layout.fillWidth: true
            Layout.preferredHeight: 50
        }
        Button {
            text: "ایجاد بکاپ از دیتابیس"
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredWidth: 200
            Layout.preferredHeight: 45
            font.family: "Kalameh"
            font.pixelSize: 16
            Rectangle{width:parent.width; height:2; anchors.bottom: parent.bottom; color: "forestgreen"}

            onClicked: {
                // Trigger database backup
                if(dbMan.createDbBackup())
                    backupSuccessDialogId.open();
                else
                    backupFailedDialogId.open();
            }
        }

        Item
        {
            Layout.fillHeight: true
        }
    }

    DialogBox.BaseDialog
    {
        id: backupSuccessDialogId
        dialogTitle : "عملیات موفق"
        dialogText: "بکاپ از دیتابیس در محل نصب برنامه ذخیره گردید."
        dialogSuccess: true
        onDialogAccepted : function(){backupSuccessDialogId.close(); backupDbId.appStackView.pop();}
    }
    DialogBox.BaseDialog
    {
        id: backupFailedDialogId
        dialogTitle: "خطا"
        dialogText: "بکاپ‌گیری از دیتابیس با خطا مواجه شد."
        dialogSuccess: false
    }
}
