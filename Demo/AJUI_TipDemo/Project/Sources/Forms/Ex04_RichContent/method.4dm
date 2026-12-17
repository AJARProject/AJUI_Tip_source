var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex04_RichContent")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		var $icon : Picture
		READ PICTURE FILE(Folder(fk resources folder).file("images/info.png").platformPath; $icon)
		Form.rich:=cs.AJUI_Tip.Tip.new({target: "btnRich"; title: "Texte riche"; theme: "light"; position: "bottom"; \
			text: "Du <b>gras</b>, de l'<i>italique</i>, du <u>souligné</u>,<br>et de la <span style=\"color:#D64545\">couleur</span>."})
		Form.icon:=cs.AJUI_Tip.Tip.new({target: "btnIcon"; theme: "info"; icon: $icon; maxWidth: 220; position: "bottom"; \
			text: "Un texte long est coupé automatiquement à la largeur maximale (maxWidth : 220). Les retours à la ligne suivent les mots."})
		Form.act:=cs.AJUI_Tip.Tip.new({target: "btnActions"; title: "Supprimer 3 fiches ?"; text: "Cette action est définitive."; theme: "modern"; closeBox: True; position: "bottom"; \
			actions: [{id: "cancel"; label: "Annuler"; align: "left"}; {id: "ok"; label: "Supprimer"; align: "right"; primary: True}]})
		// le clic sur une action arrive ici, dans le contexte du formulaire
		Form.act.on("action"; Formula(Ex04_onAction($1; $2)))
		Form.act.on("close"; Formula(Form.status:="Fermé par la case"))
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
