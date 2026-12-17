var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex02_Styles")
		Demo_formLanguage("Ex02_Styles")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		Form.tips:={}
		var $name : Text
		For each ($name; ["classic"; "light"; "dark"; "info"; "success"; "warning"; "error"; "modern"])
			Form.tips[$name]:=cs.AJUI_Tip.Tip.new({target: "th_"+$name; title: Demo_tr("ex02_theme"; $name); text: "theme(\""+$name+"\")"; theme: $name; position: "bottom"})
		End for each 
		// réglages à plat : pas besoin de connaître la structure interne
		Form.tips.custom:=cs.AJUI_Tip.Tip.new("th_custom"; Demo_tr("ex02_custom_tip")).style({background: "#5B2C83"; border: "#5B2C83"; color: "white"; font: "Georgia"; fontSize: 14; radius: 12; shadow: True; arrowCurved: True}).position("right").autoPosition(True)
	: (($e.code=On Mouse Enter) && ($e.objectName="th_@"))
		Form.tips[Substring($e.objectName; 4)].show()
	: (($e.code=On Mouse Leave) && ($e.objectName="th_@"))
		Form.tips[Substring($e.objectName; 4)].hide()
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
