var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex05_Animations")
		Demo_formLanguage("Ex05_Animations")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		Form.fade:=cs.AJUI_Tip.Tip.new("aFade"; Demo_tr("ex05_fade_tip")).fade(True; True; 400; 400).position("bottom")
		Form.blink:=cs.AJUI_Tip.Tip.new({target: "aBlink"; text: Demo_tr("ex05_blink_tip"); theme: "warning"; position: "bottom"}).blink(3; 300)
		Form.jump:=cs.AJUI_Tip.Tip.new({target: "aJump"; text: Demo_tr("ex05_jump_tip"); theme: "info"; position: "bottom"}).jump(3; 8; 250)
		Form.for:=cs.AJUI_Tip.Tip.new({target: "aFor"; text: Demo_tr("ex05_for_tip"); theme: "success"; position: "bottom"})
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
