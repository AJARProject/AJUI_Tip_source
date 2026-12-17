var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex09_HelpMode")
		Demo_formLanguage("Ex09_HelpMode")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		Form.help:=cs.AJUI_Tip.TipGroup.new([\
			{target: "name"; text: Demo_tr("ex09_name_tip")}; \
			{target: "iban"; text: Demo_tr("ex09_iban_tip")}; \
			{target: "ref"; text: Demo_tr("ex09_ref_tip")}; \
			{target: "pay"; text: Demo_tr("ex09_pay_tip"); position: "bottom"}]; \
			{theme: "info"; position: "right"; maxWidth: 240; fade: True})
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
