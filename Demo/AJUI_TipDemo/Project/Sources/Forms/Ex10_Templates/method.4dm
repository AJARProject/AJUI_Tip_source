var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex10_Templates")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		Form.status:=""
	: (($e.code=On Mouse Enter) && ($e.objectName="useTheme"))
		Form.t1:=cs.AJUI_Tip.Tip.new({target: "useTheme"; title: "Thème ajar"; text: "Déclaré une fois avec TipThemes.me.add()"; theme: "ajar"; position: "bottom"}).show()
	: (($e.code=On Mouse Leave) && ($e.objectName="useTheme"))
		If (Form.t1#Null)
			Form.t1.hide()
		End if 
	: (($e.code=On Mouse Enter) && ($e.objectName="load"))
		Form.t2:=cs.AJUI_Tip.Tip.new({templateName: "demo_modele"; templatePath: Form.templateFolder})
		If (Form.t2.failImport)
			Form.status:="Modèle introuvable : cliquez d'abord « Exporter un modèle JSON »."
		Else 
			Form.t2.target.name:="load"
			Form.t2.show()
		End if 
	: (($e.code=On Mouse Leave) && ($e.objectName="load"))
		If (Form.t2#Null)
			Form.t2.hide()
		End if 
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
