//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($form : Text)
// à appeler sur On Load de chaque exemple : titre de fenêtre dans la langue courante.
// Les libellés du formulaire sont des références « :xliff:... », traduites par 4D à l'ouverture du formulaire.
SET WINDOW TITLE(Demo_tr(Lowercase(Substring($form; 1; 4))+"_window"))  // "Ex01_Minimal" -> clé ex01_window
