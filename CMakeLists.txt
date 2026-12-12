# developer:    Samad Ghanbari
# Email:        ghanbari.Samad@gmail.com
# Qt Version:   Qt 6.5.3
# Postgresql:   16.6
# find . -type f -name "*.qml" -exec sed -i 's/B Yekan/Kalameh/g' {} +
# find . -type f -name "*.qml" -exec sed -i 's/import QtQuick.Controls.Basic/import QtQuick.Controls/g' {} +

# QXlsx v1.5
# https://github.com/QtExcel/QXlsx/releases
#INSTALL
#    cmake ./../QXlsx/ -DCMAKE_INSTALL_PREFIX=/opt/Qt/6.5.3  -DCMAKE_BUILD_TYPE=Release
#    cmake --build .
#    cmake --install .
#INCLUDE
#    add_subdirectory(QXlsx)
#    target_link_libraries(appiSchool PRIVATE QXlsx::QXlsx)
#
# build
# in release folder copy appiSchool.exe and folder named iSchool which contains qmls and place in folder named setup
# C:\Qt\6.5.3\bin\windeployqt.exe --qmldir iSchool appiSchool.exe
# copy all dll and lib files inside psql/bin folder and place in setup folder
# open inno software and give exe and setup folder  and compile it to create setup

# TAG 
# git tag -a "Version-3.2.0" -m "iSchool Version 3.2.0"

cmake_minimum_required(VERSION 3.16)

project(iSchool VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(ICON_SOURCES icon.ico)
set(app_icon_resource_windows "${CMAKE_CURRENT_SOURCE_DIR}/icon.rc")

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appiSchool
    main.cpp
    ${app_icon_resource_windows}
)

#qt_policy(SET QTP0004 NEW)

qt_add_qml_module(appiSchool
    URI iSchool
    VERSION 1.0
    RESOURCE_PREFIX "/"
    SOURCES
        backend/Backend.h
        backend/Backend.cpp
        lib/database/dbman.h
        lib/database/dbman.cpp
        lib/constantsParams.h
        #pdf
        lib/export/jsontable.h
        lib/export/jsontable.cpp
        lib/export/pdfjsontable.h
        lib/export/pdfjsontable.cpp

        #lib/model/studentStatModel.h
        #lib/imageProvider.h

    RESOURCES assets.qrc

    QML_FILES
    # Backup
    ui/backup/Db.qml

    #reset db
    ui/resetDb/ResetDb.qml

    # BASE
        ui/base/Base.qml
        ui/base/Base.js

        ui/base/BaseInsert.qml
        ui/base/BaseUpdate.qml
        ui/base/BaseDelete.qml

    #BRANCH
        ui/branch/Branches.qml
        ui/branch/Branches.js

        ui/branch/BranchInsert.qml
        ui/branch/BranchDelete.qml
        ui/branch/UpdateBranch.qml

    #Class
        ui/class/Class.qml
        ui/class/Class.js
        ui/class/ClassInsert.qml
        ui/class/ClassDelete.qml
        ui/class/ClassUpdate.qml
        ui/class/ClassCourses.qml
        ui/class/ClassStudents.qml

    #COURSES
        ui/course/Courses.qml
        ui/course/Course.js
        ui/course/CourseInsert.qml
        ui/course/CourseUpdate.qml
        ui/course/CourseDelete.qml

    #EVALUATION
        ui/evaluation/Evals.js
        ui/evaluation/Evals.qml
        ui/evaluation/EvalInsert.qml
        ui/evaluation/EvalDelete.qml
        ui/evaluation/EvalUpdate.qml

    # Field
        ui/field/Fields.qml
        ui/field/FieldInsert.qml
        ui/field/FieldUpdate.qml
        ui/field/FieldDelete.qml

    #HOME
        ui/home/HomeWindow.qml
        ui/home/HomePage.qml
        ui/home/MenubarModule.qml
        ui/home/ToolbarModule.qml
        ui/home/StepsPage.qml
        ui/home/FieldPage.qml
        ui/home/BasePage.qml
        ui/home/PeriodPage.qml
        ui/home/ClassPage.qml
        ui/home/ClassCoursePage.qml
        ui/home/ClassStudentPage.qml
        ui/home/StudentCoursesList.qml
        ui/home/CourseStudentsList.qml
        ui/home/StudentTranscriptSetting.qml
        ui/home/ClassTranscriptsSetting.qml
        ui/home/BaseAvg.qml
        ui/home/Rank.qml
        ui/home/ClassReport.qml
        ui/home/ResetPassword.qml

    # LOGIN
        ui/login/LoginWindow.qml
        ui/login/InitialLogin.qml
        ui/login/LoginForm.qml
        ui/login/NewRelease.qml
        ui/login/NoConnection.qml
        ui/login/OnMaintenance.qml

    #PERIOD
        ui/period/Periods.qml
        ui/period/Period.js

        ui/period/PeriodInsert.qml
        ui/period/PeriodUpdate.qml
        ui/period/PeriodDelete.qml

    #PUBLIC
        ui/public/BaseDialog.qml
        ui/public/EvalDialog.qml

    #STEP
        ui/step/Steps.qml
        ui/step/Step.js

        ui/step/StepInsert.qml
        ui/step/StepUpdate.qml
        ui/step/StepDelete.qml

    #STUDENT
        ui/student/Students.qml
        ui/student/Students.js
        #ui/student/Student.qml
        #ui/student/Student.js
        ui/student/StudentInsert.qml
        ui/student/StudentDelete.qml
        ui/student/StudentUpdate.qml
        ui/student/Registrations.qml
        ui/student/Register.qml
        ui/student/RegisterDelete.qml
        ui/student/StudentCourses.qml
        ui/student/StudentCourseInsert.qml
        ui/student/StudentCourseDelete.qml
        ui/student/StudentCourseEval.qml
        ui/student/FilterDelegate.qml

    #USER
            ui/user/Users.qml
            ui/user/UserFilterDelegate.qml
            ui/user/Users.js
            ui/user/User.qml
            ui/user/ChangePassDialogBox.qml
            ui/user/InsertUser.qml
            ui/user/User.js
            ui/user/DeleteUser.qml
            ui/user/UpdateUser.qml


    #STUDENT EVALS
        ui/student_evals/StudentsEvals.qml
        ui/student_evals/StudentsEvals.js
        QML_FILES ui/home/CourseRank.qml
        QML_FILES ui/home/Comments.qml
        QML_FILES ui/home/CommentInsert.qml
        QML_FILES ui/public/DeleteDialog.qml
        QML_FILES ui/home/CommentUpdate.qml
        QML_FILES
        QML_FILES ui/home/TranscriptSetting.qml
        QML_FILES ui/home/AverageReportModule.qml
        QML_FILES
        QML_FILES ui/home/CourseRankModule.qml
        QML_FILES

)



qt_add_resources(appiSchool "assets"
    PREFIX "/"

    FILES
        assets/font/yekan.ttf
        assets/font/IranNastaliq.ttf
        assets/font/ZarBd.ttf
        assets/font/TitrBd.ttf
        assets/font/Far.Afaaq.ttf
        assets/font/Phamelo.ttf
        assets/font/Daughter.ttf
        assets/font/Kalameh.ttf
        assets/font/bnazanin.ttf
        assets/font/MitraBd.ttf

        qmldir
        ui/login/qmldir
        ui/home/qmldir
        ui/user/qmldir

        resources/About.qml
        #ui/resources/ToolbarModule.qml

    #BACKGROUND
    FILES
        assets/images/background/back1.jpg
        assets/images/background/back2.jpg
        assets/images/background/back3.jpg
        assets/images/background/back4.jpg
        assets/images/background/back5.jpg

        assets/images/db.png
        assets/images/resetDb.png

    #PUBLIC
        assets/images/arrow-down.png
        assets/images/arrow-left.png
        assets/images/arrow-right.png
        assets/images/arrow-up.png
        assets/images/add.png
        assets/images/edit.png
        assets/images/cross.png
        assets/images/setting.png
        assets/images/setting2.png
        assets/images/trash.png
        assets/images/trash2.png
        assets/images/trash3.png
        assets/images/search.png
        assets/images/tick.png
        assets/images/home1.png
        assets/images/home2.png
        assets/images/toolbox.png
        assets/images/refresh.png
        assets/images/info.png
        assets/images/help.png
        assets/images/stop.png
        assets/images/stop32.png
        assets/images/reject.png
        assets/images/reject32.png
        assets/images/star.png
        assets/images/certified.png
        assets/images/certified32.png
        assets/images/check.png
        assets/images/check32.png
        assets/images/normalised.png
        assets/images/stat.png
        assets/images/change.png
        assets/images/toLeft.png
        assets/images/toRight.png
        assets/images/filter.png
        assets/images/comment.png

        help/help3.1.0.pdf

    #LOGO
    FILES
        assets/images/logo/logo64.png
        assets/images/logo/logo128.png
        assets/images/logo/logo512.png
        assets/images/logo/logo1024.png

        icon.ico

    #LOGIN
    FILES
        assets/images/login/disconnection.png
        assets/images/login/maintenance.png
        assets/images/login/release.png
    #USERS
        assets/images/user.png
        assets/images/newUser.png
        assets/images/userLady.png
        assets/images/female.png
        assets/images/users.png
        assets/images/student.png
        assets/images/parents.png
        assets/images/teacher.png
        assets/images/key1.png
        assets/images/key2.png
    #SCHOOL
        assets/images/school.png
        assets/images/school2.png
        assets/images/folder.png
        assets/images/folders.png
        assets/images/books.png

    #BRANCH
        assets/images/branch.png
    #COURSE
        assets/images/course.png
        assets/images/grade.png

    #STUDY PERIOD
        assets/images/date.png
    #CLASSROOM
        assets/images/classroom.png
        assets/images/classroom2.png
    #EVALUATION
        assets/images/evaluation.png
        assets/images/evalcat.png
        assets/images/baseAvg.png
    #LOG
        assets/images/log.png
    #REPORT
        assets/images/report.png
        assets/images/pdf.png
        assets/images/excel.png
        assets/images/download.png
        assets/images/upload.png

    #design
    assets/images/design1.png
    assets/images/design2.png
    assets/images/design3.png
    assets/images/bg.png

)


# database support
find_package(Qt6 REQUIRED COMPONENTS Sql)
target_link_libraries(appiSchool PRIVATE Qt6::Sql)
#target_link_libraries(appDbManModule PRIVATE Qt6::Sql)


# printsupport
find_package(Qt6 REQUIRED COMPONENTS  PrintSupport)
target_link_libraries(appiSchool PRIVATE  Qt6::PrintSupport)

# QXlsx
# with installed
#find_package(QXlsxQt6 REQUIRED) # or  QXlsxQt5
#target_link_libraries(appiSchool PRIVATE QXlsx::QXlsx)
# without installation
add_subdirectory(lib/QXlsx)
target_link_libraries(appiSchool PRIVATE QXlsx::QXlsx)

#QJalaliCalendar
# QCalendar inside core module and QJalali inside core private
find_package(Qt6 6.5 REQUIRED COMPONENTS Core)
target_link_libraries(appiSchool PRIVATE Qt6::Core)


# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appiSchool PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appiSchool
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)


target_link_libraries(appiSchool
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appiSchool
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
