var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex05_Animations")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		Form.fade:=cs.AJUI_Tip.Tip.new("aFade"; "Fondu entrée 400 ms / sortie 400 ms").fade(True; True; 400; 400).position("bottom")
		Form.blink:=cs.AJUI_Tip.Tip.new({target: "aBlink"; text: "Regardez-moi !"; theme: "warning"; position: "bottom"}).blink(3; 300)
		Form.jump:=cs.AJUI_Tip.Tip.new({target: "aJump"; text: "Hop !"; theme: "info"; position: "bottom"}).jump(3; 8; 250)
		Form.for:=cs.AJUI_Tip.Tip.new({target: "aFor"; text: "Je disparais seule après 2 s"; theme: "success"; position: "bottom"})
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
