import QtQuick

// Sign-ins and site data for the custom browser docks, kept between runs
// (a named profile is kept on disk). Uses WebEngineProfilePrototype on Qt 6.9+
// and falls back to WebEngineProfile on earlier Qt 6.
QtObject {
    id: holder
    readonly property var profile: {
        try {
            return Qt.createQmlObject('import QtWebEngine; WebEngineProfilePrototype { storageName: "docks" }', holder).instance()
        } catch (e) {
            return Qt.createQmlObject('import QtWebEngine; WebEngineProfile { storageName: "docks" }', holder)
        }
    }
}
