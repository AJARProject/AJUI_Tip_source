var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex08_Tour")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		Form.items:=[{name: "Alpha"}; {name: "Beta"}; {name: "Gamma"}]
		Form.status:=""
		Form.tour:=cs.AJUI_Tip.TipTour.new([\
			{target: "search"; title: "Rechercher"; text: "Tapez un mot : la liste se filtre pendant la frappe."; position: "bottom"}; \
			{target: "btnNew"; title: "Créer"; text: "Ajoute un élément à la liste."; position: "bottom"}; \
			{target: "btnExport"; title: "Exporter"; text: "Enregistre la liste en <b>CSV</b>."; position: "right"}; \
			{target: "list"; title: "La liste"; text: "Double-cliquez une ligne pour l'ouvrir."; position: "right"}])
		Form.tour.onEnd(Formula(Form.status:="Visite terminée."))
		Form.tour.onStep(Formula(Form.status:="Étape "+String($1+1)))
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
