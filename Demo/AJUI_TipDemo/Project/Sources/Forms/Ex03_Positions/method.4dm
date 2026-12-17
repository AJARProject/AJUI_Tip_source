var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex03_Positions")
		Demo_formLanguage("Ex03_Positions")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		Form.auto:=True
		Form.tip:=cs.AJUI_Tip.Tip.new({target: "target"; text: Demo_tr("ex03_pos"); theme: "light"; name: "pos"})
		Form.edge:=cs.AJUI_Tip.Tip.new({target: "edge"; text: Demo_tr("ex03_edge_tip"); position: "left"; maxWidth: 220; autoPosition: True; theme: "warning"})
	: (($e.code=On Clicked) && ($e.objectName="p_@"))
		var $pos : Text
		$pos:=Replace string(Substring($e.objectName; 3); "_"; "-")
		Form.tip.configure({text: "position(\""+$pos+"\")"; position: $pos; autoPosition: Form.auto}).show()
	: (($e.code=On Mouse Enter) && ($e.objectName="edge"))
		Form.edge.autoPosition(Form.auto).position("left").show()
	: (($e.code=On Mouse Leave) && ($e.objectName="edge"))
		Form.edge.hide()
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
