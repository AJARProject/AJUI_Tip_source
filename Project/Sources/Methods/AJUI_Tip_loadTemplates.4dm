//%attributes = {"invisible":true,"shared":true}
// AJUI_Tip_loadTemplates ( { $folderPath } ) -> collection
//
// $folderPath : (texte, optionnel) dossier (chemin plateforme, "#" = dossier Resources de l'hôte).
//               Par défaut : Resources/AJUI_Tip_Templates de l'hôte.
// Résultat : une bulle (TipLegacy, compatible 1.8 et 2.0) par fichier .json trouvé (récursif).

#DECLARE($folderPath : Text) : Collection

var $folder : 4D.Folder
var $file : 4D.File
var $tips : Collection:=[]

Case of 
	: ((Count parameters=0) || ($folderPath=""))
		$folder:=Folder(fk resources folder; *).folder("AJUI_Tip_Templates")
	: ($folderPath="#@")
		$folder:=Folder(Replace string($folderPath; "#"; Folder(fk resources folder; *).platformPath; 1); fk platform path)
	Else 
		$folder:=Folder($folderPath; fk platform path)
End case 

If ($folder.exists)
	For each ($file; $folder.files(fk recursive).query("extension = :1"; ".json"))
		$tips.push(cs.TipLegacy.new({templateName: $file.name; templatePath: $file.parent.platformPath}))
	End for each 
End if 

return $tips
