var $e : Object
var $t : cs.AJUI_Tip.Tip
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Demo_load("Ex06_ListboxORDA")
		If (Form.smoke#Null)
			SET TIMER(20)
		End if 
		Demo_seed()
		Form.products:=ds.Product.all().orderBy("name")
		Form.row:=0
		Form.tip:=cs.AJUI_Tip.Tip.new({name: "row"; theme: "light"; position: "right-middle"; maxWidth: 260; autoPosition: True})
	: (($e.code=On Mouse Move) && ($e.objectName="lb"))
		Ex06_hover(Num($e.row))  // ligne sous la souris, donnée par l'événement On Mouse Move
	: (($e.code=On Mouse Leave) && ($e.objectName="lb"))
		Form.row:=0
		Form.tip.hide()
	: (($e.code=On Timer) && (Form.smoke#Null))
		Demo_smokeStep()  // test automatique uniquement (Demo_SmokeAll)
	: ($e.code=On Unload)
		cs.AJUI_Tip.TipRegistry.me.hideAll()
End case 
