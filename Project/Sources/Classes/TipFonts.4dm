// ----------------------------------------------------
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// TipFonts — résout une liste de polices "Arial,Helvetica" vers la première police installée.
// Singleton de process : FONT LIST n'est appelé qu'une fois par process (1.8 l'appelait deux fois par dessin).
// https://developer.4d.com/docs/21-R4/Concepts/classes#singleton-classes

property _installed : Collection
property _cache : Object

singleton Class constructor()
	This._installed:=Null
	This._cache:={}
	
Function resolve($fontList : Text) : Text
	var $font; $name : Text
	var $result : Text:=""
	If (This._cache[$fontList]#Null)
		return This._cache[$fontList]
	End if 
	If (This._installed=Null)
		ARRAY TEXT($_fonts; 0)
		FONT LIST($_fonts)
		This._installed:=[]
		ARRAY TO COLLECTION(This._installed; $_fonts)
	End if 
	For each ($font; Split string($fontList; ","; sk trim spaces+sk ignore empty strings))
		If ($result="")
			$name:=$font
			If (This._installed.indexOf($name)>=0)
				$result:=$name
			End if 
		End if 
	End for each 
	If ($result="")
		$result:="Arial"
	End if 
	This._cache[$fontList]:=$result
	return $result
	
Function clear()
	This._installed:=Null
	This._cache:={}
