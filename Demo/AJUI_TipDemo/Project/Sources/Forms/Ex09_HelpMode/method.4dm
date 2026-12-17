var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex09_HelpMode")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		Form.help:=cs.AJUI_Tip.TipGroup.new([\
			{target: "name"; text: "Nom du bénéficiaire, tel qu'il figure sur la facture."}; \
			{target: "iban"; text: "21 caractères pour un compte suisse : <b>CH</b> + 19 chiffres."}; \
			{target: "ref"; text: "Référence QR à 27 chiffres (bulletin QR)."}; \
			{target: "pay"; text: "Rien n'est débité avant votre confirmation."; position: "bottom"}]; \
			{theme: "info"; position: "right"; maxWidth: 240; fade: True})
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
