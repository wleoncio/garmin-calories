using Toybox.WatchUi;
using Toybox.System;
using Toybox.Graphics as Gfx;

class MyNumberFactory extends WatchUi.PickerFactory{

    function initialize() {
        PickerFactory.initialize();
    }


	function getDrawable(item, isSelected){
		return new WatchUi.Text({:text=>item.toString(),
			:color=>Gfx.COLOR_LT_GRAY,
			:font=>Gfx.FONT_NUMBER_MILD,
			:locX=>WatchUi.LAYOUT_HALIGN_CENTER, :locY=>WatchUi.LAYOUT_VALIGN_CENTER,
			:justification=>Gfx.TEXT_JUSTIFY_CENTER});
	}
	
	function getSize(){ return 200; }

	function getValue(item){ return item;}
}

class MyPickerDelegate extends WatchUi.PickerDelegate{

    var _app;

    function initialize(app) {
        PickerDelegate.initialize();
        _app = app;
    }

	function onAccept( values ){
        ownTargetOffset = values[0];
        _app.Storage.setValue("OTO", ownTargetOffset);
		WatchUi.popView(WatchUi.SLIDE_DOWN);
		return true;
	}
	
	function onCancel( ){ 
        return true; 
    }
} 