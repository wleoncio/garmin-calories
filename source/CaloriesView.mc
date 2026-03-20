import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Time.Gregorian;
import Toybox.Time;

class CaloriesView extends WatchUi.View {

    var width;
    var height;
	var fontTitle       = Graphics.FONT_NUMBER_MILD;
    var fontDescription = Graphics.FONT_XTINY;
		
	var fTH;

    function initialize() {
        View.initialize();
    }

    // Load your resources here
    function onLayout(dc as Dc) as Void {
        width=dc.getWidth();
        height=dc.getHeight();
    	fTH=dc.getFontHeight(fontTitle);
    }

    // Update the view
    function onUpdate(dc as Dc) as Void {

        var curCalories = ActivityMonitor.getInfo().calories;
        //var targetCalories;
        var restCalories; 

        var today = Gregorian.info(Time.now(), Time.FORMAT_MEDIUM);		
	    var profile = UserProfile.getProfile();
	    var age    = today.year - profile.birthYear;
	    var weight = profile.weight / 1000.0;

	    if (profile.gender == UserProfile.GENDER_MALE) {
		    restCalories = 5.2 - 6.116*age + 7.628*profile.height + 12.2*weight;
	    } else {// female
		    restCalories = -197.6 - 6.116*age + 7.628*profile.height + 12.2*weight;
	    }
		
		var activeCalories = curCalories - Math.round((today.hour*60+today.min) * restCalories / 1440 ).toNumber();
        var totalTargetCalories = activeCalories + Math.round(restCalories).toNumber() * ownTargetOffset/100;

        dc.setColor(Graphics.COLOR_BLACK,Graphics.COLOR_BLACK);
        dc.clear();

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);

        dc.drawText(width / 2, height * 0.2 - fTH / 2, fontTitle, totalTargetCalories, Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(width / 2, height*0.02, fontDescription, Application.loadResource(Rez.Strings.MainDayTarget), Graphics.TEXT_JUSTIFY_CENTER);

        dc.drawText(width / 2, height / 2 - fTH / 2, fontTitle, eatCalories, Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(width / 2, height / 3, fontDescription, Application.loadResource(Rez.Strings.MainDayConsumed), Graphics.TEXT_JUSTIFY_CENTER);

        dc.drawText(width / 2, height * 0.83 - fTH / 2, fontTitle, totalTargetCalories - eatCalories, Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(width / 2, height * 0.66, fontDescription, Application.loadResource(Rez.Strings.MainDayRest), Graphics.TEXT_JUSTIFY_CENTER);

        dc.drawLine(0, height * 0.33, width, height * 0.33);
        dc.drawLine(0, height * 0.66, width, height * 0.66);
    }
}

(:glance)
class CaloriesGlanceView extends WatchUi.GlanceView {

	var width;
    var height;
	var fontTitle=Graphics.FONT_GLANCE;
	var fontData=Graphics.FONT_GLANCE_NUMBER;
		
	var fTH;	

    function initialize() {
        GlanceView.initialize();    	         
    }
    
    function onLayout(dc) {
    	width=dc.getWidth();
        height=dc.getHeight();
    	fTH=dc.getFontHeight(fontData);
    }
    
    function onUpdate(dc) {

        var curCalories = ActivityMonitor.getInfo().calories;
        //var targetCalories;
        var restCalories; 

        var today   = Gregorian.info(Time.now(), Time.FORMAT_MEDIUM);		
	    var profile = UserProfile.getProfile();
	    var age     = today.year - profile.birthYear;
	    var weight  = profile.weight / 1000.0;

	    if (profile.gender == UserProfile.GENDER_MALE) {
		    restCalories = 5.2 - 6.116*age + 7.628*profile.height + 12.2*weight;
	    } else {// female
		    restCalories = -197.6 - 6.116*age + 7.628*profile.height + 12.2*weight;
	    }
		
		var activeCalories = curCalories - Math.round((today.hour*60+today.min) * restCalories / 1440 ).toNumber();
        var totalTargetCalories = activeCalories + Math.round(restCalories).toNumber()  * ownTargetOffset/100;

        var start = eatCalories * width / totalTargetCalories;

		dc.setColor(Graphics.COLOR_BLACK,Graphics.COLOR_BLACK);
		dc.clear();
		
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
		dc.drawText(0, 0, fontTitle,"kcal", Graphics.TEXT_JUSTIFY_LEFT);
		dc.drawText(0, height - fTH, fontData,eatCalories, Graphics.TEXT_JUSTIFY_LEFT);
        dc.drawText(width, height - fTH, fontData, totalTargetCalories-eatCalories, Graphics.TEXT_JUSTIFY_RIGHT);

        dc.setColor(Graphics.COLOR_DK_GRAY,Graphics.COLOR_TRANSPARENT);
        dc.fillRectangle(0, height / 2 - 4, width, 2);

        dc.setColor(Graphics.COLOR_GREEN,Graphics.COLOR_TRANSPARENT);
        dc.fillRectangle(start, height / 2 - 8, width - start, 8);
    }
}

class CaloriesDelegate extends WatchUi.BehaviorDelegate {
	
	hidden var _view;
	hidden var _app;

    function initialize(app, view) {
        BehaviorDelegate.initialize();
		_app = app;
        _view = view;
    }

    function onSelect() {
		var view = new $.SecondView();
		WatchUi.pushView(view, new SecondDelegate(_app, view), WatchUi.SLIDE_IMMEDIATE);
		return true;
    }

    function onMenu() {
		// Generate a new Menu with a drawable Title
        var menu = new WatchUi.Menu2({:title=>Application.loadResource(Rez.Strings.MenuSettingString)});

        // Add menu items for demonstrating toggles, checkbox and icon menu items
		menu.addItem(new WatchUi.MenuItem(Application.loadResource(Rez.Strings.MenuTargetTitle), Application.loadResource(Rez.Strings.MenuTargetSubtitle), "OwnTargetId", null));

		// Show the menu in a new view
		WatchUi.pushView(menu, new $.M2Delegate(_app), WatchUi.SLIDE_UP );

        return true;
	}
    
}
