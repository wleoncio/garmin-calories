using Toybox.WatchUi;
using Toybox.System;
using Toybox.Graphics as Gfx;


class M2Delegate extends WatchUi.Menu2InputDelegate {

    var _app;

    function initialize(app) {
            Menu2InputDelegate.initialize();
            _app = app;
        }

    //! Handle an item being selected
    //! @param item The selected menu item
    function onSelect(item ) as Void { 
        var id = item.getId(); 
        if (id.equals("OwnTargetId") ) {

            WatchUi.pushView(new WatchUi.Picker({:title=>new WatchUi.Text({:text=>Application.loadResource(Rez.Strings.MenuTargetPicker),
        																   :font=>Gfx.FONT_MEDIUM,
        																   :locX=>WatchUi.LAYOUT_HALIGN_CENTER, 
        																   :locY=>WatchUi.LAYOUT_VALIGN_CENTER,
																		   :justification=>Gfx.TEXT_JUSTIFY_CENTER, 
                                                                           :color=>Gfx.COLOR_LT_GRAY}), 
												 :pattern=>[new MyNumberFactory()],
												 :defaults=>[ownTargetOffset]}),

												 new MyPickerDelegate(_app), WatchUi.SLIDE_UP );
            
        }
    }

    //! Handle the back key being pressed
    public function onBack() as Void {
        WatchUi.popView(WatchUi.SLIDE_DOWN);
    }

} 