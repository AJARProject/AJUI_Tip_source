//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($name : Text; $ok : Boolean; $detail : Variant)
// enregistre un contrôle du formulaire SelfTest
Form.checks.push({name: $name; ok: $ok; detail: $detail})
