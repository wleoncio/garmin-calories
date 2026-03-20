import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class CaloriesApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    // onStart() is called on application start up
    function onStart(state as Dictionary?) as Void {
    }

    // onStop() is called when your application is exiting
    function onStop(state as Dictionary?) as Void {
    }

    // Return the initial view of your application here
    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [ new CaloriesView() ];
    }

}

function getApp() as CaloriesApp {
    return Application.getApp() as CaloriesApp;
}