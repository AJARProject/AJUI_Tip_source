var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex01_Minimal")
		Demo_formLanguage("Ex01_Minimal")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		// 1) créer la bulle une fois, la garder dans Form
		Form.tip:=cs.AJUI_Tip.Tip.new("btnSave"; Demo_tr("ex01_tip"))
	: (($e.code=On Mouse Enter) && ($e.objectName="btnSave"))
		Form.tip.show()  // 2) l'afficher
	: (($e.code=On Mouse Leave) && ($e.objectName="btnSave"))
		Form.tip.hide()
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
