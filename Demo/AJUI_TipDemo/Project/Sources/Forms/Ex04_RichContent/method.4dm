var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex04_RichContent")
		Demo_formLanguage("Ex04_RichContent")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		var $icon : Picture
		READ PICTURE FILE(Folder(fk resources folder).file("images/info.png").platformPath; $icon)
		Form.rich:=cs.AJUI_Tip.Tip.new({target: "btnRich"; title: Demo_tr("ex04_rich"); theme: "light"; position: "bottom"; \
			text: Demo_tr("ex04_rich_text")})
		Form.icon:=cs.AJUI_Tip.Tip.new({target: "btnIcon"; theme: "info"; icon: $icon; maxWidth: 220; position: "bottom"; \
			text: Demo_tr("ex04_icon_text")})
		Form.act:=cs.AJUI_Tip.Tip.new({target: "btnActions"; title: Demo_tr("ex04_confirm"); text: Demo_tr("ex04_final"); theme: "modern"; closeBox: True; position: "bottom"; \
			actions: [{id: "cancel"; label: Demo_tr("ex04_cancel"); align: "left"}; {id: "ok"; label: Demo_tr("ex04_delete"); align: "right"; primary: True}]})
		// le clic sur une action arrive ici, dans le contexte du formulaire
		Form.act.on("action"; Formula(Ex04_onAction($1; $2)))
		Form.act.on("close"; Formula(Form.status:=Demo_tr("ex04_closed")))
		Form.status:=""
	: (($e.code=On Mouse Enter) && ($e.objectName="btnRich"))
		Form.rich.show()
	: (($e.code=On Mouse Leave) && ($e.objectName="btnRich"))
		Form.rich.hide()
	: (($e.code=On Mouse Enter) && ($e.objectName="btnIcon"))
		Form.icon.show()
	: (($e.code=On Mouse Leave) && ($e.objectName="btnIcon"))
		Form.icon.hide()
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
