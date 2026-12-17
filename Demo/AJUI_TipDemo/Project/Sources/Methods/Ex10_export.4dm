//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// export() écrit les réglages de la bulle en JSON (format 1.8, lisible par New AJUI_Tip({templateName}))
var $folder : 4D.Folder
$folder:=Folder(fk database folder).folder("Templates")
Form.templateFolder:=$folder.platformPath
cs.AJUI_Tip.Tip.new({theme: "success"; title: "Depuis un modèle"; text: "Réglages relus depuis demo_modele.json"; position: "bottom"; closeBox: True}).export("demo_modele"; Form.templateFolder)
Form.status:="Modèle écrit : "+$folder.file("demo_modele.json").platformPath
