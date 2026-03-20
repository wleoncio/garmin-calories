import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Time.Gregorian;
import Toybox.Time;

class SecondView extends WatchUi.View {

    var width;
    var height;
	var fontSubtitle=Graphics.FONT_MEDIUM;
		
    var fSH;

    const calAdder     = [10, 50, 100, 300];
    var activeCalAdder = 2; 
    var calToAdd;

    function initialize() {
        View.initialize();
        calToAdd = 0;
    }

    // Load your resources here
    function onLayout(dc as Dc) as Void {
        width  = dc.getWidth();
        height = dc.getHeight();
        fSH    = dc.getFontHeight(fontSubtitle);
    }

    // Update the view
    function onUpdate(dc as Dc) as Void {

        // Draw black background
        dc.setColor(Graphics.COLOR_BLACK,Graphics.COLOR_BLACK);
        dc.clear();

        // Draw white area on the top
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.fillRectangle(0, 0, width, height*0.33); 

        // Draw the line with what to add
        dc.drawText(width/2, height*0.66 - fSH/2, fontSubtitle, calAdder[activeCalAdder], Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(width*0.33, height*0.66 - fSH/2, fontSubtitle, "+", Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(width*0.75, height*0.66 - fSH/2, fontSubtitle, "kcal", Graphics.TEXT_JUSTIFY_CENTER);
        
        // Draw the options above and below
        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        if (activeCalAdder > 0) {
            dc.drawText(width/2, height*0.66 - fSH/2 - fSH , fontSubtitle, calAdder[activeCalAdder-1], Graphics.TEXT_JUSTIFY_CENTER);
        }
        if (activeCalAdder < 3) {
            dc.drawText(width/2, height*0.66 - fSH/2 + fSH, fontSubtitle, calAdder[activeCalAdder+1], Graphics.TEXT_JUSTIFY_CENTER);
        }
        
        // Draw the sum of what to add
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_TRANSPARENT);
        dc.drawText(width/2, height*0.18 - fSH/2, fontSubtitle, calToAdd+" kcal", Graphics.TEXT_JUSTIFY_CENTER);
    }

    public function increaseAddCal() {
        if (activeCalAdder < 3) {activeCalAdder+=1;}
        WatchUi.requestUpdate();
    }

    public function decreaseAddCal() {
        if (activeCalAdder > 0) {activeCalAdder-=1;}
        WatchUi.requestUpdate();
    }

    public function addCalories() {
        eatCalories+=calAdder[activeCalAdder]; //this is the global daily variable for later storage
        calToAdd+=calAdder[activeCalAdder];    //this is a local variable shown in the white field  
        eatDate = Time.today().value();
        WatchUi.requestUpdate();
    }

}

class SecondDelegate extends WatchUi.BehaviorDelegate {

	hidden var _view;
	hidden var _app;

	function initialize(app, view) {
        BehaviorDelegate.initialize();
		_app = app;
        _view = view;
    }

	function onNextPage() {
		_view.increaseAddCal();
		return true;
	}

	function onPreviousPage() {
		_view.decreaseAddCal();
		return true;
	}

	function onSelect() {
		_view.addCalories();
		return true;
	}

	function onBack() {
		_app.Storage.setValue("CALORIES", eatCalories); 
		_app.Storage.setValue("DATE", eatDate);
		return false;
	}
}
