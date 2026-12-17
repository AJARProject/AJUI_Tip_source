// ----------------------------------------------------
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// TipRegistry — noms automatiques et bulles visibles du process (pour AJUI_Tip_clearCache / hideAll).
// Ne garde que les bulles affichées : une bulle cachée n'est plus référencée (pas de fuite, contrairement
// à <>AJUI_Tip_Storage en 1.8).

property counter : Integer
property visible : Collection

singleton Class constructor()
	This.counter:=0
	This.visible:=[]
	
Function nextName() : Text
	This.counter+=1
	return "tip"+String(This.counter)
	
Function add($tip : cs.Tip)
	If (This.visible.indexOf($tip)<0)
		This.visible.push($tip)
	End if 
	
Function remove($tip : cs.Tip)
	var $i : Integer
	$i:=This.visible.indexOf($tip)
	If ($i>=0)
		This.visible.remove($i)
	End if 
	
Function hideAll()
	var $tip : cs.Tip
	For each ($tip; This.visible.copy())
		$tip._hideNow()
	End for each 
	This.visible:=[]
