var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex11_Legacy")
		Demo_formLanguage("Ex11_Legacy")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		// 1.8 : un setter par réglage, noms en majuscule
		Form.old:=New AJUI_Tip
		Form.old.TipName("ancien")
		Form.old.TargetName("old")
		Form.old.TextLabel(Demo_tr("ex11_old_tip"))
		Form.old.TipPosition("bottom-center")
		Form.old.BackgroundColor("#FFE08A")
		Form.old.CornerRadius(8)
		Form.old.CloseBoxDisplay(True)
		// 2.0 : la même chose, configurée par objet et chaînable
		Form.new:=cs.AJUI_Tip.Tip.new({target: "new"; text: Demo_tr("ex11_new_tip"); position: "bottom"; style: {background: "#FFE08A"; radius: 8}; closeBox: True})
	: (($e.code=On Mouse Enter) && ($e.objectName="old"))
		Form.old.Show()
	: (($e.code=On Mouse Enter) && ($e.objectName="new"))
		Form.new.show()
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
