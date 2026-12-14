pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Fusion
import QtQuick.Layouts

import "./../public" as DialogBox

Page {
    id: deletePage

    required property int period_id
    required property int step_id
    required property string period_name
    required property string step_name
    required property string city
    required property string branch_name
    required property bool passed

    signal deletedSignal();
    signal popSignal();

    background: Rectangle{anchors.fill: parent; color: "lavenderblush"}

    ColumnLayout
    {
        anchors.fill: parent

        Text {
            Layout.fillWidth: true
            Layout.preferredHeight: 64
            verticalAlignment: Qt.AlignVCenter
            horizontalAlignment: Qt.AlignHCenter
            text: "حذف سال تحصیلی"
            font.family: "Kalameh"
            font.pixelSize: 24
            font.bold: true
            color: "darkcyan"
            style: Text.Outline
            styleColor: "white"
        }

        Rectangle
        {
            Layout.fillHeight: true
            Layout.fillWidth: true
            color: "transparent"

            ScrollView
            {
                height: parent.height
                width: parent.width
                contentHeight: centerBoxSDId.height + 100

                Rectangle
                {
                    id: centerBoxSDId
                    color:"snow"
                    width:  (parent.width < 700)? parent.width : 700
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.margins: 10
                    implicitHeight: periodDeleteCL.height + 100

                    radius: 10
                    Item {
                        anchors.fill: parent
                        anchors.margins: 10

                        ColumnLayout
                        {
                            id: periodDeleteCL
                            width: parent.width

                            GridLayout
                            {
                                id: periodDeleteGL
                                columns: 2
                                rows: 5
                                rowSpacing: 20
                                columnSpacing: 10
                                Layout.preferredWidth:  parent.width

                                Text {
                                    text: "شعبه"
                                    Layout.minimumWidth: 200
                                    Layout.maximumWidth: 200
                                    Layout.preferredHeight: 50
                                    verticalAlignment: Text.AlignVCenter
                                    horizontalAlignment: Text.AlignLeft
                                    font.family: "Kalameh"
                                    color:"darkcyan"
                                    font.pixelSize: 16
                                }
                                Text
                                {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 50
                                    verticalAlignment: Text.AlignVCenter
                                    horizontalAlignment: Text.AlignLeft
                                    font.family: "Kalameh"
                                    font.pixelSize: 16
                                    text: deletePage.city + " - " + deletePage.branch_name
                                    font.bold: true
                                }

                                Text {
                                    text: "دوره "
                                    Layout.minimumWidth: 200
                                    Layout.maximumWidth: 200
                                    Layout.preferredHeight: 50
                                    verticalAlignment: Text.AlignVCenter
                                    horizontalAlignment: Text.AlignLeft
                                    font.family: "Kalameh"
                                    color:"darkcyan"
                                    font.pixelSize: 16
                                }
                                Text
                                {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 50
                                    verticalAlignment: Text.AlignVCenter
                                    horizontalAlignment: Text.AlignLeft
                                    font.family: "Kalameh"
                                    font.pixelSize: 16
                                    text: deletePage.step_name
                                    font.bold: true
                                }


                                Text {
                                    text: "سال تحصیلی"
                                    Layout.minimumWidth: 200
                                    Layout.maximumWidth: 200
                                    Layout.preferredHeight: 50
                                    verticalAlignment: Text.AlignVCenter
                                    horizontalAlignment: Text.AlignLeft
                                    font.family: "Kalameh"
                                    color:"darkcyan"
                                    font.pixelSize: 16
                                }
                                Text
                                {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 50
                                    verticalAlignment: Text.AlignVCenter
                                    horizontalAlignment: Text.AlignLeft
                                    font.family: "Kalameh"
                                    font.pixelSize: 16
                                    text: deletePage.period_name
                                    font.bold: true
                                }

                                Text {
                                    text: "وضعیت سال تحصیلی"
                                    Layout.minimumWidth: 200
                                    Layout.maximumWidth: 200
                                    Layout.preferredHeight: 50
                                    verticalAlignment: Text.AlignVCenter
                                    horizontalAlignment: Text.AlignLeft
                                    font.family: "Kalameh"
                                    color:"darkcyan"
                                    font.pixelSize: 16
                                }
                                Text
                                {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 50
                                    verticalAlignment: Text.AlignVCenter
                                    horizontalAlignment: Text.AlignLeft
                                    font.family: "Kalameh"
                                    font.pixelSize: 16
                                    text: (deletePage.passed)? "سال تحصیلی مختومه" : "سال تحصیلی جاری"
                                    font.bold: true
                                }

                                Item
                                {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 50
                                }


                                Rectangle {
                                    Layout.columnSpan: 2
                                    Layout.preferredHeight: 50
                                    Layout.fillWidth: true

                                    color: "#FF9999"
                                    radius: 5

                                    Switch {
                                        id: cascaseSW

                                        anchors.centerIn: parent

                                        text: "حذف کلیه اطلاعات زیرمجموعه سال‌تحصیلی"
                                        checked: false

                                        font.family: "Kalameh"
                                        font.pixelSize: 16

                                        palette.text: "black"
                                        palette.highlight: "red"
                                    }
                                }

                            }

                            Item
                            {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 50
                            }


                            Item
                            {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 50
                            }

                            Button
                            {
                                background: Item{}
                                icon.source: "qrc:/assets/images/trash3.png"
                                icon.width: 64
                                icon.height: 64
                                icon.color:"transparent"
                                Layout.preferredHeight: 64
                                Layout.preferredWidth: 64
                                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                                opacity: 0.5
                                onClicked: periodDelDialog.open();
                                hoverEnabled: true
                                onHoveredChanged:
                                {
                                    if(hovered)
                                    {
                                        this.opacity = 1
                                        this.scale = 1.1
                                    }
                                    else
                                    {
                                        this.opacity = 0.8
                                        this.scale = 1
                                    }
                                }
                            }

                        }

                    }
                }
            }
        }

    }

    DialogBox.BaseDialog
    {
        id: periodDelDialog
        dialogTitle:  "حذف سال تحصیلی"
        dialogText: "آیا از حذف سال تحصیلی از سامانه مطمئن می‌باشید؟"
        acceptVisible: true
        rejectVisible: true

        onDialogAccepted: function(){
            if(dbMan.periodDelete(deletePage.period_id, cascaseSW.checked)){
                deletePage.deletedSignal();
                periodSuccessDelDialog.open();
            }
            else
                periodErrorDelDialog.open();
        }
    }

    DialogBox.BaseDialog
    {
        id: periodSuccessDelDialog
        dialogTitle:  "حذف سال تحصیلی"
        dialogText: "حذف سال تحصیلی با موفقیت صورت پذیرفت"
        acceptVisible: true
        dialogSuccess: true
        onDialogAccepted: function(){
            periodSuccessDelDialog.close();
            deletePage.popSignal();
        }
    }

    DialogBox.BaseDialog
    {
        id: periodErrorDelDialog
        dialogTitle:  "خطا"
        dialogText: "حذف سال تحصیلی با مشکل مواجه شد"
        acceptVisible: true
        dialogSuccess: false
    }
}
