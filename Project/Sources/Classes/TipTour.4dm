// ----------------------------------------------------
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// cs.AJUI_Tip.TipTour — visite guidée : une seule bulle qui passe d'étape en étape.
//   $tour:=cs.AJUI_Tip.TipTour.new([{target: "search"; title: "Recherche"; text: "Tapez un nom..."; position: "bottom"}; ...])
//   $tour.start()
// Pied de bulle : « ‹ Précédent », « Suivant › » / « Terminer », et « n / N ». Le clic passe par CALL FORM :
// la navigation s'exécute dans le contexte du formulaire de la fenêtre.

property steps : Collection
property index : Integer
property tip : cs.Tip
property labels : Object
property _onEnd : 4D.Function
property _onStep : 4D.Function

Class constructor($steps : Collection; $options : Object)
	This.steps:=$steps
	This.index:=-1
	// libellés par défaut dans la langue courante (Resources/<langue>.lproj/AJUI_Tip.xlf) ; anglais si la traduction manque
	This.labels:={previous: This._localized("ajui_tip_tour_previous"; "‹ Previous"); next: This._localized("ajui_tip_tour_next"; "Next ›"); done: This._localized("ajui_tip_tour_done"; "Done"); counter: "{n} / {count}"}
	This.tip:=cs.Tip.new({name: "tour"; theme: "modern"; closeBox: True; maxWidth: 260; autoPosition: True})
	If ($options#Null)
		If (Value type($options.labels)=Is object)
			This.tip._merge(This.labels; $options.labels)
		End if 
		This.tip.configure($options)
	End if 
	This.tip._state.owner:=This
	
Function start() : cs.TipTour
	return This.goTo(0)
	
Function next() : cs.TipTour
	If (This.index>=(This.steps.length-1))
		return This.stop()
	End if 
	return This.goTo(This.index+1)
	
Function previous() : cs.TipTour
	If (This.index>0)
		return This.goTo(This.index-1)
	End if 
	return This
	
Function goTo($index : Integer) : cs.TipTour
	var $step : Object
	var $actions : Collection
	If (($index<0) || ($index>=This.steps.length))
		return This
	End if 
	This.index:=$index
	$step:=This.steps[$index]
	This.tip.target.name:=String($step.target)
	This.tip.text.value:=String($step.text)
	This.tip.text.title:=String($step.title)
	If (String($step.position)="")
		This.tip.position("bottom")
	Else 
		This.tip.position(String($step.position))
	End if 
	$actions:=[]
	If ($index>0)
		$actions.push({id: "previous"; label: This.labels.previous; align: "left"})
	End if 
	If ($index<(This.steps.length-1))
		$actions.push({id: "next"; label: This.labels.next; align: "right"; primary: True})
	Else 
		$actions.push({id: "done"; label: This.labels.done; align: "right"; primary: True})
	End if 
	$actions.push({id: "counter"; label: Replace string(Replace string(This.labels.counter; "{n}"; String($index+1)); "{count}"; String(This.steps.length)); align: "left"})
	This.tip.withActions($actions)
	This.tip.show()
	If (This._onStep#Null)
		This._onStep.call(Null; $index; $step)
	End if 
	return This
	
Function stop() : cs.TipTour
	This.tip.hide()
	This.index:=-1
	If (This._onEnd#Null)
		This._onEnd.call(Null; This)
	End if 
	return This
	
Function onEnd($handler : 4D.Function) : cs.TipTour
	This._onEnd:=$handler
	return This
	
Function onStep($handler : 4D.Function) : cs.TipTour
	This._onStep:=$handler
	return This
	
Function get isRunning() : Boolean
	return This.index>=0
	
Function _onAction($id : Text; $tip : cs.Tip)
	// appelé par cs.Tip._dispatch (contexte du formulaire de la fenêtre)
	Case of 
		: ($id="next")
			This.next()
		: ($id="previous")
			This.previous()
		: ($id="done")
			This.stop()
		: ($id="close")  // case de fermeture : la bulle est déjà cachée
			This.index:=-1
			If (This._onEnd#Null)
				This._onEnd.call(Null; This)
			End if 
	End case 

Function _localized($key : Text; $fallback : Text) : Text
	var $s : Text
	$s:=Localized string($key)
	If ($s="")
		$s:=$fallback
	End if 
	return $s
