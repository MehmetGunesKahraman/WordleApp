/****************************************************************************
** Generated QML type registration code
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include <QtQml/qqml.h>
#include <QtQml/qqmlmoduleregistration.h>

#if __has_include(<letterchecker.h>)
#  include <letterchecker.h>
#endif


#if !defined(QT_STATIC)
#define Q_QMLTYPE_EXPORT Q_DECL_EXPORT
#else
#define Q_QMLTYPE_EXPORT
#endif
Q_QMLTYPE_EXPORT void qml_register_types_WordleDemo()
{
    qmlRegisterModule("WordleDemo", 254, 0);
    QT_WARNING_PUSH QT_WARNING_DISABLE_DEPRECATED
    qmlRegisterTypesAndRevisions<LetterChecker>("WordleDemo", 254);
    qmlRegisterEnum<LetterChecker::LetterState>("LetterChecker::LetterState");
    QT_WARNING_POP
    qmlRegisterModule("WordleDemo", 254, 254);
}

static const QQmlModuleRegistration wordleDemoRegistration("WordleDemo", qml_register_types_WordleDemo);
