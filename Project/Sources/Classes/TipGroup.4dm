// ----------------------------------------------------
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// cs.AJUI_Tip.TipGroup — un ensemble de bulles affichées ou cachées ensemble (mode « aide », légende...).
//   $help:=cs.AJUI_Tip.TipGroup.new([{target: "name"; text: "Nom complet"}; {target: "email"; text: "..."}]; {theme: "info"})
//   $help.toggle()

property tips : Collection
property visible : Boolean
property common : Object

Class constructor($definitions : Collection; $common : Object)
	var $def : Object
	This.tips:=[]
	This.visible:=False
	This.common:=$common  // réglages communs, réutilisés par add() sans 2e paramètre
	If ($definitions#Null)
		For each ($def; $definitions)
			This.add($def; $common)
		End for each 
	End if 
	
Function add($definition : Variant; $common : Object) : cs.TipGroup
	// $definition : un cs.Tip, ou un objet de configuration (fusionné avec $common)
	var $config : Object
	If (OB Instance of($definition; cs.Tip))
		This.tips.push($definition)
	Else 
		$config:={}
		If (Count parameters<2)
			$common:=This.common
		End if 
		If ($common#Null)
			$config:=OB Copy($common)
		End if 
		If (Value type($definition)=Is object)
			$config:=This._mergeFlat($config; $definition)
		End if 
		This.tips.push(cs.Tip.new($config))
	End if 
	return This
	
Function showAll() : cs.TipGroup
	var $tip : cs.Tip
	For each ($tip; This.tips)
		$tip.show()
	End for each 
	This.visible:=True
	return This
	
Function hideAll() : cs.TipGroup
	var $tip : cs.Tip
	For each ($tip; This.tips)
		$tip.hide()
	End for each 
	This.visible:=False
	return This
	
Function toggle() : cs.TipGroup
	If (This.visible)
		return This.hideAll()
	End if 
	return This.showAll()
	
Function theme($name : Text) : cs.TipGroup
	var $tip : cs.Tip
	For each ($tip; This.tips)
		$tip.theme($name)
	End for each 
	return This
	
Function find($target : Text) : cs.Tip
	var $tip : cs.Tip
	For each ($tip; This.tips)
		If ($tip.target.name=$target)
			return $tip
		End if 
	End for each 
	return Null
	
Function _mergeFlat($base : Object; $over : Object) : Object
	var $key : Text
	For each ($key; $over)
		If ((Value type($over[$key])=Is object) && (Value type($base[$key])=Is object))
			$base[$key]:=This._mergeFlat($base[$key]; $over[$key])
		Else 
			$base[$key]:=$over[$key]
		End if 
	End for each 
	return $base
