var $e : Object
$e:=FORM Event
Case of 
	: ($e.code=On Load)
		Form.tips:=cs.AJUI_Tip.TipGroup.new([]; {theme: "light"; position: "right"; maxWidth: 320})
		Form.tips.add({target: "go_Ex01"; text: "Survolez ou cliquez le bouton. Une ligne pour créer, une ligne pour afficher."})
		Form.tips.add({target: "go_Ex02"; text: "Chaque bouton montre un thème fourni. « Perso » montre style() avec des clés à plat."})
		Form.tips.add({target: "go_Ex03"; text: "12 positions. La flèche suit l'alignement (règle 1.8). Le bouton « Bord gauche » montre autoPosition."})
		Form.tips.add({target: "go_Ex04"; text: "Texte riche (balises b, i, u, br, span style), icône, maxWidth, case de fermeture et boutons d'action."})
		Form.tips.add({target: "go_Ex05"; text: "Les animations tournent dans le minuteur du sous-formulaire : aucun process, aucun DELAY PROCESS."})
		Form.tips.add({target: "go_Ex06"; text: "Survolez une ligne : la bulle se place sur la cellule (at()) et son texte vient de l'entité (ProductEntity.tipText())."})
		Form.tips.add({target: "go_Ex07"; text: "Cliquez « Valider » avec des champs vides ou faux. Chaque erreur s'affiche à côté de son champ et disparaît dès la correction."})
		Form.tips.add({target: "go_Ex08"; text: "Une seule bulle passe d'étape en étape. Les boutons « Précédent / Suivant / Terminer » sont dans la bulle."})
		Form.tips.add({target: "go_Ex09"; text: "Le bouton « ? » affiche ou cache l'aide de tous les champs. Pratique pour un écran complexe ou une première utilisation."})
		Form.tips.add({target: "go_Ex10"; text: "Définissez un style une fois (thème maison ou modèle JSON) et réutilisez-le partout, comme en 1.8."})
		Form.tips.add({target: "go_Ex11"; text: "Le code écrit pour AJUI_Tip 1.8 continue de fonctionner. Comparez avec l'écriture 2.0 juste à côté."})
	: (($e.code=On Mouse Enter) && ($e.objectName="go_@"))
		Form.tips.find($e.objectName).show()
	: (($e.code=On Mouse Leave) && ($e.objectName="go_@"))
		Form.tips.find($e.objectName).hide()
End case 
