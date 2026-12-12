pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Fusion
import QtQuick.Layouts

import "./../public" as DialogBox

Page {
    id: resetDbId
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
            text: "بازنشانی دیتابیس"
            font.family: "Kalameh"
            font.pixelSize: 24
            font.bold: true
            color: "darkcyan"
            style: Text.Outline
            styleColor: "white"
        }

        Image {
            id: reesetDbImageId
            source: "qrc:/assets/images/resetDb.png"
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredWidth: 128
            Layout.preferredHeight: 128

        }
        Item
        {
            Layout.fillWidth: true
            Layout.preferredHeight: 50
        }

        Text {
            Layout.fillWidth: true
            Layout.preferredHeight: 64
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: "جهت بازنشانی دیتابیس لازم است رمزعبور ادمین دیتابیس را وارد نمایید."
            font.family: "Kalameh"
            font.pixelSize: 24
            font.bold: true
            color: "darkred"
            style: Text.Outline
            styleColor: "white"
        }
        Item
        {
            Layout.fillWidth: true
            Layout.preferredHeight: 50
        }

        TextField {
               id: adminPassword
               Rectangle{width:parent.width; height:2; anchors.bottom: parent.bottom; color: "forestgreen"}
               Layout.alignment: Qt.AlignHCenter
                Layout.preferredWidth: 200
                Layout.preferredHeight: 45

               placeholderText: "رمز عبور ادمین دیتابیس"
               echoMode: TextInput.Password
               horizontalAlignment: TextInput.AlignHCenter
           }

        Button {
            text: "بازنشانی دیتابیس"
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredWidth: 200
            Layout.preferredHeight: 45
            font.family: "Kalameh"
            font.pixelSize: 16
            Rectangle{width:parent.width; height:2; anchors.bottom: parent.bottom; color: "darkred"}
            enabled: adminPassword.text.trim().length > 0
            onClicked: {
                // Trigger database backup
                if(dbMan.checkDBPassword(adminPassword.text.trim()))
                {
                    if(dbMan.resetDatabase())
                        resetSuccessDialogId.open();
                    else
                        resetFailedDialogId.open();
                }
                else
                {
                     passFailedDialogId.open();
                }
            }
        }

        Item
        {
            Layout.fillHeight: true
        }
    }

    DialogBox.BaseDialog
    {
        id: resetSuccessDialogId
        dialogTitle : "عملیات موفق"
        dialogText: "بازنشانی دیتابیس با موفقیت انجام شد."
        dialogSuccess: true
        onDialogAccepted : function(){resetSuccessDialogId.close(); resetDbId.appStackView.pop();}
    }
    DialogBox.BaseDialog
    {
        id: resetFailedDialogId
        dialogTitle: "خطا"
        dialogText: "بازنشانی دیتابیس با خطا مواجه شد."
        dialogSuccess: false
    }

    DialogBox.BaseDialog
    {
        id: passFailedDialogId
        dialogTitle: "خطا"
        dialogText: "رمزعبور وارد شده صحیح نمی‌باشد."
        dialogSuccess: false
    }
}

