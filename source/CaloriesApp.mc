import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;
import Toybox.Time;

var eatCalories;
var eatDate;
var ownTarget=false;
var ownTargetOffset;

class CaloriesApp extends Application.AppBase {

    hidden var _controller;

    function initialize() {
        AppBase.initialize();
    }

    // onStart() is called on application start up
    function onStart(state as Dictionary?) as Void {
        
        eatCalories     = self.Storage.getValue("CALORIES");
        eatDate         = self.Storage.getValue("DATE");
        ownTargetOffset = self.Storage.getValue("OTO");
        
        var today       = Time.today().value();

        if (ownTargetOffset == null) {ownTargetOffset = 100;}

        if (eatCalories == null || eatDate == null || eatDate != today) {
            eatCalories = 0;
            eatDate = today;
        }
    }

    // onStop() is called when your application is exiting
    function onStop(state as Dictionary?) as Void {
    }

    //public function getInitialView() as Array<Views or InputDelegates>? {
    public function getInitialView() as [Views] or [Views, InputDelegates] {
        var view     = new $.CaloriesView();
        var delegate = new $.CaloriesDelegate(self, view);
        //return [ view, delegate] as Array<Views or InputDelegates>;
        return [view, delegate];
    }

    (:glance)    
	function getGlanceView() {
        return [ new CaloriesGlanceView() ];
    } 

}

function getApp() as CaloriesApp {
    return Application.getApp() as CaloriesApp;
}