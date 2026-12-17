//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// un thème = un objet de réglages à plat ; il vit le temps du process (singleton de process)
cs.AJUI_Tip.TipThemes.me.add("ajar"; {background: "#003B5C"; border: "#00A3E0"; borderSize: 2; color: "#FFFFFF"; font: "Helvetica Neue"; fontSize: 13; radius: 4; padding: 6; shadow: True})
Form.status:="Thème « ajar » déclaré. Thèmes disponibles : "+cs.AJUI_Tip.TipThemes.me.names().join(", ")
