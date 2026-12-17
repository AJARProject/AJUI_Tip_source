var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex08_Tour")
		Demo_formLanguage("Ex08_Tour")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		Form.items:=[{name: "Alpha"}; {name: "Beta"}; {name: "Gamma"}]
		Form.status:=""
		Form.tour:=cs.AJUI_Tip.TipTour.new([\
			{target: "search"; title: Demo_tr("ex08_s1_title"); text: Demo_tr("ex08_s1_text"); position: "bottom"}; \
			{target: "btnNew"; title: Demo_tr("ex08_s2_title"); text: Demo_tr("ex08_s2_text"); position: "bottom"}; \
			{target: "btnExport"; title: Demo_tr("ex08_s3_title"); text: Demo_tr("ex08_s3_text"); position: "right"}; \
			{target: "list"; title: Demo_tr("ex08_s4_title"); text: Demo_tr("ex08_s4_text"); position: "right"}])
		Form.tour.onEnd(Formula(Form.status:=Demo_tr("ex08_end")))
		Form.tour.onStep(Formula(Form.status:=Demo_tr("ex08_step"; String($1+1))))
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
