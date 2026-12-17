// AJUI_Tip_container — formulaire partagé affiché dans chaque copie de l'objet "AJUI_Tip_sf" de l'hôte.
// La valeur liée du conteneur est la bulle (cs.Tip) : OBJECT SET VALUE côté hôte déclenche
// On Bound Variable Change ici. Les animations tournent sur le minuteur du sous-formulaire
// (SET TIMER dans un sous-formulaire : On Timer est généré dans le sous-formulaire).
// https://developer.4d.com/docs/21-R4/FormObjects/subform_overview
// https://developer.4d.com/docs/21-R4/commands/set-timer

var $tip : Object

$tip:=OBJECT Get subform container value
If (Value type($tip)#Is object)
	return 
End if 
If (Not(OB Instance of($tip; cs.Tip)))
	return 
End if 

Case of 
	: ((Form event code=On Load) | (Form event code=On Bound Variable Change))
		$tip._attach()
	: (Form event code=On Timer)
		$tip._tick()
	: (Form event code=On Unload)
		SET TIMER(0)
End case 
