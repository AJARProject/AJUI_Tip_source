// Formulaire SelfTest : test automatique du composant dans un vrai formulaire (GUI).
// Lancé par Demo_SelfTest. Écrit SelfTest_result.json et des captures dans le dossier du projet.
var $evt : Integer
var $t : cs.AJUI_Tip.Tip
var $p : Picture
var $o : Object
$evt:=Form event code
Case of 
	: ($evt=On Load)
		Form.checks:=[]
		Form.step:=0
		Form.t0:=Milliseconds
		SET TIMER(20)
	: ($evt=On Timer)
		Form.step:=Form.step+1
		// Try : une erreur dans une étape est journalisée comme contrôle échoué, jamais de dialogue bloquant
		Try
		Case of 
			: (Form.step=1)
				Form.tip:=cs.AJUI_Tip.Tip.new({target: "target"; text: "Bonjour depuis SelfTest"; position: "right-middle"; name: "t1"})
				Form.tip.show()
				SelfTest_check("show crée l'objet dupliqué"; OBJECT Get type(*; Form.tip.objectName)#Object type unknown; Form.tip.objectName)
				SelfTest_check("isVisible"; Form.tip.isVisible; "")
			: (Form.step=2)
				$o:=Form.tip._state
				SelfTest_check("conteneur attaché (On Load/BVC du sous-formulaire)"; Num($o.attached)>0; {attached: $o.attached; frames: $o.frames})
				SelfTest_check("objet visible"; OBJECT Get visible(*; Form.tip.objectName); "")
				SelfTest_shot("st_1_show")
			: (Form.step=3)
				Form.tip.text.value:="Texte modifié (re-show)"
				Form.tip.show()
			: (Form.step=4)
				SelfTest_check("re-show sur la même bulle redessine (attach/frames)"; (Num(Form.tip._state.attached)+Num(Form.tip._state.frames))>2; {attached: Form.tip._state.attached; frames: Form.tip._state.frames})
				SelfTest_shot("st_2_reshow")
				Form.tip.hide()
			: (Form.step=5)
				SelfTest_check("hide cache l'objet"; Not(OBJECT Get visible(*; Form.tip.objectName)); "")
				Form.fade:=cs.AJUI_Tip.Tip.new({target: "target2"; text: "Fondu 600 ms"; position: "bottom-center"; name: "fade"; theme: "info"}).fade(True; True; 600; 600)
				Form.fade.show()
			: (Form.step=7)
				SelfTest_check("fondu : plusieurs images (On Timer du sous-formulaire)"; Num(Form.fade._state.frames)>1; {frames: Form.fade._state.frames; phase: Form.fade._state.phase})
				SelfTest_shot("st_3_fade")
				Form.fade.hide()
			: (Form.step=11)
				SelfTest_check("fondu de sortie terminé -> caché"; Not(Form.fade.isVisible) && Not(OBJECT Get visible(*; Form.fade.objectName)); {phase: Form.fade._state.phase; displayed: Form.fade._state.displayed})
				Form.closed:=False
				Form.cb:=cs.AJUI_Tip.Tip.new({target: "target"; text: "Case de fermeture"; position: "top-left"; name: "cb"; closeBox: True})
				Form.cb.on("close"; Formula(Form.closed:=True))
				Form.cb.show()
			: (Form.step=12)
				// simule le clic sur la case (le conteneur appelle _onClick -> CALL FORM -> _dispatch)
				EXECUTE METHOD IN SUBFORM(Form.cb.objectName; Formula($1._onClick("closebox")); *; Form.cb)
			: (Form.step=14)
				SelfTest_check("case de fermeture -> on(close) + caché"; Bool(Form.closed) && Not(Form.cb.isVisible); {closed: Form.closed})
				Form.tour:=cs.AJUI_Tip.TipTour.new([{target: "target"; title: "Étape 1"; text: "Le bouton cible"}; {target: "target2"; title: "Étape 2"; text: "Le deuxième"; position: "bottom"}; {target: "name"; title: "Étape 3"; text: "Le champ"}])
				Form.tour.start()
			: (Form.step=15)
				SelfTest_shot("st_4_tour1")
				EXECUTE METHOD IN SUBFORM(Form.tour.tip.objectName; Formula($1._onClick("action_next")); *; Form.tour.tip)
			: (Form.step=17)
				SelfTest_check("visite : Suivant -> étape 2"; Form.tour.index=1; {index: Form.tour.index; target: Form.tour.tip.target.name})
				SelfTest_shot("st_5_tour2")
				Form.tour.stop()
				Form.group:=cs.AJUI_Tip.TipGroup.new([{target: "target"; text: "Aide du bouton"}; {target: "name"; text: "Aide du champ"; position: "right-middle"}]; {theme: "light"})
				Form.group.showAll()
			: (Form.step=18)
				SelfTest_check("groupe : 2 bulles visibles"; Form.group.tips[0].isVisible & Form.group.tips[1].isVisible; "")
				SelfTest_shot("st_6_group")
				Form.group.hideAll()
				Form.legacy:=New AJUI_Tip
				Form.legacy.TipName("legacy")
				Form.legacy.TargetName("target2")
				Form.legacy.TextLabel("API 1.8 (New AJUI_Tip)")
				Form.legacy.TipPosition("left-middle")
				Form.legacy.Show()
			: (Form.step=19)
				SelfTest_check("API 1.8 : Show"; Form.legacy.tip.isVisible && OBJECT Get visible(*; Form.legacy.tip.objectName); "")
				SelfTest_shot("st_7_legacy")
				Form.legacy.Hide()
				Form.err:=""
				Try
					cs.AJUI_Tip.Tip.new({target: "target"; text: "x"; name: "noph"}).placeholder("inexistant").show()
				Catch
					Form.err:=Last errors.first().message
				End try
				SelfTest_check("placeholder absent -> erreur explicite"; Form.err="@AJUI_Tip_sf@" || (Form.err="@inexistant@"); Form.err)
			: (Form.step=20)
				SET TIMER(0)
				$o:={startedAt: Timestamp; ms: Milliseconds-Form.t0; version: Application version(*); checks: Form.checks; \
					passed: Form.checks.query("ok = :1"; True).length; failed: Form.checks.query("ok = :1"; False).length}
				Folder(fk database folder).file("SelfTest_result.json").setText(JSON Stringify($o; *))
				If (Bool(Storage.selfTest.quit))
					QUIT 4D
				End if 
		End case 
		Catch
			SelfTest_check("étape "+String(Form.step)+" : erreur 4D"; False; Last errors)
		End try
		// garde-fou : au-delà de 60 s, on écrit le résultat et on quitte
		If (((Milliseconds-Form.t0)>60000) & (Form.step<20))
			Form.step:=19
		End if 
End case 
