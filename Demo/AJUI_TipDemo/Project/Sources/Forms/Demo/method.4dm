var $e : Object
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Form.tips:=cs.AJUI_Tip.TipGroup.new([]; {theme: "light"; position: "right"; maxWidth: 320})
		Form.tips.add({target: "go_Ex01"; text: Demo_tr("demo_tip_ex01")})
		Form.tips.add({target: "go_Ex02"; text: Demo_tr("demo_tip_ex02")})
		Form.tips.add({target: "go_Ex03"; text: Demo_tr("demo_tip_ex03")})
		Form.tips.add({target: "go_Ex04"; text: Demo_tr("demo_tip_ex04")})
		Form.tips.add({target: "go_Ex05"; text: Demo_tr("demo_tip_ex05")})
		Form.tips.add({target: "go_Ex06"; text: Demo_tr("demo_tip_ex06")})
		Form.tips.add({target: "go_Ex07"; text: Demo_tr("demo_tip_ex07")})
		Form.tips.add({target: "go_Ex08"; text: Demo_tr("demo_tip_ex08")})
		Form.tips.add({target: "go_Ex09"; text: Demo_tr("demo_tip_ex09")})
		Form.tips.add({target: "go_Ex10"; text: Demo_tr("demo_tip_ex10")})
		Form.tips.add({target: "go_Ex11"; text: Demo_tr("demo_tip_ex11")})
		Demo_language("")  // libellés et style du sélecteur dans la langue courante
	: (($e.code=On Mouse Enter) && ($e.objectName="go_@"))
		Form.tips.find($e.objectName).show()
	: (($e.code=On Mouse Leave) && ($e.objectName="go_@"))
		Form.tips.find($e.objectName).hide()
End case 
