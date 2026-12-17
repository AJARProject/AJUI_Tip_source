// La méthode objet est appelée pour chaque événement activé du bouton (On Clicked, On Mouse Enter, On Mouse Leave) :
// n'ouvrir l'exemple que sur On Clicked. Sans ce test, survoler le bouton ouvrait l'exemple, et si le pointeur
// était sur un bouton à l'ouverture du lanceur, l'exemple s'ouvrait tout seul au démarrage.
// (doc Events/overview.md : la méthode objet est appelée pour l'objet dont l'événement est activé.)
If (Form event code=On Clicked)
	Demo_open("Ex04_RichContent")
End if 
