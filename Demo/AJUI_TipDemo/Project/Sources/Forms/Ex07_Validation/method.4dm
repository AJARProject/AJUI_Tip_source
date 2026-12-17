var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex07_Validation")
		Demo_formLanguage("Ex07_Validation")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		Form.email:=""
		Form.age:=""
		Form.zip:=""
		Form.status:=""
		// une bulle d'erreur par champ, même style : un TipGroup avec des réglages communs
		Form.errors:=cs.AJUI_Tip.TipGroup.new([{target: "email"; name: "e_email"}; {target: "age"; name: "e_age"}; {target: "zip"; name: "e_zip"}]; {theme: "error"; position: "right"; maxWidth: 260})
	: ($e.code=On Data Change)
		// le champ corrigé perd sa bulle
		$t:=Form.errors.find($e.objectName)
		If ($t#Null)
			$t.hide()
		End if 
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
