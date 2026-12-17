// ----------------------------------------------------
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// cs.AJUI_Tip.TipThemes — thèmes de bulles (objets « style » à plat, voir cs.Tip.style()).
// Singleton de process : cs.AJUI_Tip.TipThemes.me.add("marque"; {background: "#123"; color: "white"})
// https://developer.4d.com/docs/21-R4/Concepts/classes#singleton-classes

property themes : Object
property defaultTheme : Text

singleton Class constructor()
	var $font : Text:="Helvetica Neue,Segoe UI,Arial"
	This.defaultTheme:=""
	This.themes:={}
		// padding : en plus du rayon d'angle (règle 1.8, voir TipRenderer)
	This.themes.classic:={background: "yellow"; backgroundOpacity: 50; border: "gray"; borderOpacity: 100; borderSize: 1; radius: 5; \
		color: "gray"; font: "Arial,Helvetica,MS Sans Serif"; fontSize: 11; textOpacity: 100; padding: 10; shadow: False; arrowCurved: False}
	This.themes.light:={background: "#FFFFFF"; backgroundOpacity: 100; border: "#C8CDD3"; borderOpacity: 100; borderSize: 1; radius: 8; \
		color: "#1F2933"; font: $font; fontSize: 12; textOpacity: 100; padding: 4; shadow: True; shadowOffset: 2; linkColor: "#2563EB"}
	This.themes.dark:={background: "#2B2F36"; backgroundOpacity: 96; border: "#2B2F36"; borderOpacity: 100; borderSize: 1; radius: 8; \
		color: "#F5F7FA"; font: $font; fontSize: 12; textOpacity: 100; padding: 4; shadow: True; shadowOffset: 2; linkColor: "#8AB4F8"}
	This.themes.info:={background: "#E8F1FD"; backgroundOpacity: 100; border: "#4A90E2"; borderOpacity: 100; borderSize: 1; radius: 6; \
		color: "#0B3D75"; font: $font; fontSize: 12; textOpacity: 100; padding: 5; shadow: False; linkColor: "#0B3D75"}
	This.themes.success:={background: "#E7F6EC"; backgroundOpacity: 100; border: "#2E9E5B"; borderOpacity: 100; borderSize: 1; radius: 6; \
		color: "#14532D"; font: $font; fontSize: 12; textOpacity: 100; padding: 5; shadow: False; linkColor: "#14532D"}
	This.themes.warning:={background: "#FFF6E0"; backgroundOpacity: 100; border: "#F0A500"; borderOpacity: 100; borderSize: 1; radius: 6; \
		color: "#6B4E00"; font: $font; fontSize: 12; textOpacity: 100; padding: 5; shadow: False; linkColor: "#6B4E00"}
	This.themes.error:={background: "#FDECEC"; backgroundOpacity: 100; border: "#D64545"; borderOpacity: 100; borderSize: 1; radius: 6; \
		color: "#7F1D1D"; font: $font; fontSize: 12; textOpacity: 100; padding: 5; shadow: False; linkColor: "#7F1D1D"}
	This.themes.modern:={background: "#1E293B"; backgroundOpacity: 100; border: "#1E293B"; borderOpacity: 100; borderSize: 1; radius: 10; \
		color: "#F8FAFC"; font: $font; fontSize: 13; textOpacity: 100; padding: 4; shadow: True; shadowOffset: 3; \
		arrowCurved: True; arrowWidth: 18; arrowHeight: 9; linkColor: "#7DD3FC"}
	
Function get($name : Text) : Object
	If (This.themes[$name]=Null)
		return Null
	End if 
	return OB Copy(This.themes[$name])
	
Function add($name : Text; $style : Object) : cs.TipThemes
	This.themes[$name]:=OB Copy($style)
	return This
	
Function names() : Collection
	return OB Keys(This.themes)
	
Function setDefault($name : Text) : cs.TipThemes
	// thème appliqué à toute nouvelle bulle du process ("" = valeurs 1.8)
	This.defaultTheme:=$name
	return This
