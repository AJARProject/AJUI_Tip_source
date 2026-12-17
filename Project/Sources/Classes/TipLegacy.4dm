// ----------------------------------------------------
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// TipLegacy — objet renvoyé par la méthode partagée « New AJUI_Tip » (API 1.8 à majuscules).
// Enveloppe un cs.Tip (propriété tip) : chaque fonction 1.8 relaie vers l'accesseur 2.0 correspondant ;
// sans paramètre elle renvoie la valeur. Les propriétés 1.8 (global, text, target, container, arrow,
// closeBox, subForm, animation, debug) restent lisibles et modifiables : ce sont celles de la bulle.
// (Une sous-classe de Tip donnait 41 avertissements « nom presque identique » : show/Show, hide/Hide...)

property tip : cs.Tip

Class constructor($description : Object)
	If (Count parameters>=1)
		This.tip:=cs.Tip.new($description)
	Else 
		This.tip:=cs.Tip.new()
	End if 
	
Function get global() : Object
	return This.tip.global
	
Function get text() : Object
	return This.tip.text
	
Function get target() : Object
	return This.tip.target
	
Function get container() : Object
	return This.tip.container
	
Function get arrow() : Object
	return This.tip.arrow
	
Function get closeBox() : Object
	return This.tip.closeBox
	
Function get subForm() : Object
	return This.tip.subForm
	
Function get animation() : Object
	return This.tip.animation
	
Function get debug() : Object
	return This.tip.debug
	
Function get failImport() : Boolean
	return This.tip.failImport
	
Function _relay($function : Text; $params : Collection) : Variant
	var $r : Variant
	$r:=This.tip[$function].apply(This.tip; $params)
	If ($params.length=0)
		return $r
	End if 
	return Null
	
Function CheckRebuild($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("checkRebuild"; Copy parameters)
	
Function TipName($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("name"; Copy parameters)
	
Function TipDuration($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("tipDuration"; Copy parameters)
	
Function AutoRebuild($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("autoRebuild"; Copy parameters)
	
Function Hide($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("hide"; Copy parameters)
	
Function Show($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("show"; Copy parameters)
	
Function Export($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("export"; Copy parameters)
	
Function TextLabel($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("label"; Copy parameters)
	
Function TextRotation($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("textRotation"; Copy parameters)
	
Function TextFontSize($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("fontSize"; Copy parameters)
	
Function TextFontName($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("fontName"; Copy parameters)
	
Function TextFontColor($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("fontColor"; Copy parameters)
	
Function TextOpacity($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("textOpacity"; Copy parameters)
	
Function TargetName($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("targetName"; Copy parameters)
	
Function TipPosition($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("position"; Copy parameters)
	
Function TargetOffset($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("targetOffset"; Copy parameters)
	
Function TargetCoordinates($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("targetCoordinates"; Copy parameters)
	
Function TargetMargin($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("targetMargin"; Copy parameters)
	
Function CornerRadius($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("cornerRadius"; Copy parameters)
	
Function TipboxMaxWidth($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("maxWidth"; Copy parameters)
	
Function TipboxMaxHeight($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("maxHeight"; Copy parameters)
	
Function Padding($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("padding"; Copy parameters)
	
Function BorderSize($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("borderSize"; Copy parameters)
	
Function BorderColor($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("borderColor"; Copy parameters)
	
Function BorderOpacity($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("borderOpacity"; Copy parameters)
	
Function BackgroundColor($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("backgroundColor"; Copy parameters)
	
Function BackgroundOpacity($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("backgroundOpacity"; Copy parameters)
	
Function GlobalOpacity($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("globalOpacity"; Copy parameters)
	
Function ActivateShadow($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("shadow"; Copy parameters)
	
Function ShadowOffset($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("shadowOffset"; Copy parameters)
	
Function ArrowWidth($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("arrowWidth"; Copy parameters)
	
Function ArrowHeight($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("arrowHeight"; Copy parameters)
	
Function ArrowPosition($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("arrowPosition"; Copy parameters)
	
Function ArrowOffset($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("arrowOffset"; Copy parameters)
	
Function Curved($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("curved"; Copy parameters)
	
Function ArrowCurve($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("arrowCurve"; Copy parameters)
	
Function CornerCurveStart($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("cornerCurveStart"; Copy parameters)
	
Function CornerCurveEnd($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("cornerCurveEnd"; Copy parameters)
	
Function CloseBoxDisplay($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("closeBoxDisplay"; Copy parameters)
	
Function CloseBoxSize($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("closeBoxSize"; Copy parameters)
	
Function SubformName($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("subformName"; Copy parameters)
	
Function ActivateAnimation($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("animated"; Copy parameters)
	
Function AnimationRefresh($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("animationFrameRate"; Copy parameters)
	
Function BlinkNumber($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("blinkNumber"; Copy parameters)
	
Function BlinkDuration($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("blinkDuration"; Copy parameters)
	
Function BlinkOn($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("blinkOn"; Copy parameters)
	
Function JumpNumber($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("jumpNumber"; Copy parameters)
	
Function JumpOn($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("jumpOn"; Copy parameters)
	
Function JumpDuration($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("jumpDuration"; Copy parameters)
	
Function JumpOffset($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("jumpOffset"; Copy parameters)
	
Function ActivateFadeIn($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("fadeIn"; Copy parameters)
	
Function ActivateFadeOut($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("fadeOut"; Copy parameters)
	
Function TimerFadeIn($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("timerFadeIn"; Copy parameters)
	
Function TimerFadeOut($p1 : Variant; $p2 : Variant; $p3 : Variant; $p4 : Variant) : Variant
	return This._relay("timerFadeOut"; Copy parameters)
	
