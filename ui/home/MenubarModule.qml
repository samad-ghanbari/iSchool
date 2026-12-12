pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Fusion

import "./../user/" as UserModule
import "./../branch/"
import "./../step" as StepModule
import "./../field" as FieldModule
import "./../base" as BaseModule
import "./../period" as PeriodModule
import "./../class" as ClassModule
import "./../student" as StudentModule
import "./../course" as CourseModule
import "./../evaluation" as EvalModule

import "./../backup/" as BackupModule
import "./../resetDb/" as ResetModule


MenuBar {
    id: menubarId
    //property alias menuSettingTBId: menuSettingTBId
    property bool toolbarView: true
    font.family: "Kalameh"
    font.pixelSize: 16
    visible: admin

    required property StackView appStackView;

    Menu {
        title: "مدیریت"
        font.family: "Kalameh"
        font.pixelSize: 16
        Action {
            text: "شعبه‌ها";
            enabled: superAdmin

            onTriggered:
            {
                if(menubarId.appStackView.currentItem.objectName === "branchesON")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(branchesComponent, {objectName: "branchesON"});
            }

            icon.source: "qrc:/assets/images/branch.png"; icon.width: 24;icon.height:24;icon.color:"transparent"
        }
        MenuSeparator { }
        Action {
            text: "دوره‌ها";
            enabled: admin
            onTriggered:
            {
                if(menubarId.appStackView.currentItem.objectName === "stepsON")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(stepsComponent, {objectName: "stepsON"});
            }

            icon.source: "qrc:/assets/images/school.png"; icon.width: 24;icon.height:24;icon.color:"transparent"
        }
        MenuSeparator { }
        Action {
            text: "رشته‌ها";
            enabled: admin
            onTriggered:
            {
                if(menubarId.appStackView.currentItem.objectName === "fieldsON")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(fieldsComponent, {objectName: "fieldsON"});
            }

            icon.source: "qrc:/assets/images/books.png"; icon.width: 24;icon.height:24;icon.color:"transparent"
        }
        MenuSeparator { }
        Action {
            text: "پایه‌های ‌تحصیلی";
            enabled: admin
            onTriggered:
            {
                if(menubarId.appStackView.currentItem.objectName === "baseON")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(baseComponent, {objectName: "baseON"});
            }

            icon.source: "qrc:/assets/images/school2.png"; icon.width: 24;icon.height:24;icon.color:"transparent"
        }
        MenuSeparator { }
        Action {
            text: "سال‌های ‌تحصیلی";
            enabled: admin
            onTriggered:
            {
                if(menubarId.appStackView.currentItem.objectName === "studyPeriodON")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(studyPeriodComponent, {objectName: "studyPeriodON"});
            }

            icon.source: "qrc:/assets/images/date.png"; icon.width: 24;icon.height:24;icon.color:"transparent"
        }
        MenuSeparator { }
        Action {
            text: "کلاس‌ها";
            enabled: admin;
            onTriggered:{
                if(menubarId.appStackView.currentItem.objectName === "classON")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(classComponent, {objectName: "classON"});
            }
            icon.source: "qrc:/assets/images/classroom.png"; icon.width: 24;icon.height:24;icon.color:"transparent"
        }
        MenuSeparator { }
        Action {
            text: "درس‌ها";
            enabled: admin;
            onTriggered:
            {
                if(menubarId.appStackView.currentItem.objectName === "courseON")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(coursesComponent, {objectName: "courseON"});
            }
            icon.source: "qrc:/assets/images/course.png";
            icon.width: 24;icon.height:24;icon.color:"transparent"
        }
        MenuSeparator { }
        Action {
            text: "دانش‌آموزان";
            enabled: admin;
            onTriggered:
            {
                if(menubarId.appStackView.currentItem.objectName === "studentsON")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(studentsComponent, {objectName: "studentsON"});
            }
            icon.source: "qrc:/assets/images/student.png";
            icon.width: 24;icon.height:24;icon.color:"transparent"
        }
        MenuSeparator { }
        Action {
            text: "ارزیابی‌ها";
            enabled: superAdmin;
            onTriggered:
            {
                if(menubarId.appStackView.currentItem.objectName === "evalsON")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(evalsComponent, {objectName: "evalsON"});
            }
            icon.source: "qrc:/assets/images/evaluation.png";
            icon.width: 24;icon.height:24;icon.color:"transparent"
        }
        MenuSeparator { }
        Action {
            text: "لیست کاربران";
            enabled: superAdmin

            onTriggered:
            {
                if(menubarId.appStackView.currentItem.objectName === "usersON")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(usersComponent,{objectName: "usersON"});
            }
            icon.source: "qrc:/assets/images/users.png"; icon.width: 24;icon.height:24;icon.color:"transparent"
        }
        MenuSeparator { }
        Action {
            text: "بکاپ‌گیری از دیتابیس";
            enabled: superAdmin

            onTriggered:
            {
                if(menubarId.appStackView.currentItem.objectName === "backupOn")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(backupComponent,{objectName: "backupOn"});
            }
            icon.source: "qrc:/assets/images/db.png"; icon.width: 24;icon.height:24;icon.color:"transparent"
        }
        MenuSeparator { }
        Action {
            text: "بازنشانی دیتابیس";
            enabled: superAdmin

            onTriggered:
            {
                if(menubarId.appStackView.currentItem.objectName === "dbResetOn")
                menubarId.appStackView.pop();

                menubarId.appStackView.push(resetDbComponent,{objectName: "dbResetOn"});
            }
            icon.source: "qrc:/assets/images/resetDb.png"; icon.width: 24;icon.height:24;icon.color:"transparent"
        }

        // MenuSeparator { }

        // Action {
        //     text: "مشاهده لاگ‌ها";
        //     onTriggered:
        //     {
        //     }
        //     icon.source: "qrc:/assets/images/log.png"; icon.width: 24;icon.height:24;icon.color:"transparent"
        // }


    }



    Component
    {
        id: usersComponent
        UserModule.Users{ appStackView: menubarId.appStackView;}
    }

    Component
    {
        id: branchesComponent
        Branches{ appStackView: menubarId.appStackView;}
    }
    Component
    {
        id: stepsComponent
        StepModule.Steps{
            appStackView : menubarId.appStackView
        }
    }
    Component
    {
        id: fieldsComponent
        FieldModule.Fields{
            appStackView : menubarId.appStackView
        }
    }
    Component
    {
        id: baseComponent
        BaseModule.Base{
            appStackView: menubarId.appStackView;
        }
    }
    Component
    {
        id: studyPeriodComponent
        PeriodModule.Periods{appStackView: menubarId.appStackView;}
    }
    Component
    {
        id: classComponent
        ClassModule.Class{appStackView: menubarId.appStackView;}
    }

    // //student
    Component
    {
        id: studentsComponent
        StudentModule.Students{appStackView: menubarId.appStackView;}
    }

    //Course
    Component
    {
        id: coursesComponent
        CourseModule.Courses{appStackView: menubarId.appStackView;}
    }

    //Evals
    Component
    {
        id: evalsComponent
        EvalModule.Evals{appStackView: menubarId.appStackView;}
    }


    // Backup
    Component
    {
        id: backupComponent
        BackupModule.Db{appStackView: menubarId.appStackView;}
    }

    // reset db
    Component
    {
        id: resetDbComponent
        ResetModule.ResetDb{appStackView: menubarId.appStackView;}
    }

}
