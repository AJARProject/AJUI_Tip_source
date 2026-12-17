// ----------------------------------------------------
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// TipRenderer — dessine une bulle AJUI_Tip en SVG (texte), sans dépendance au composant 4D SVG.
// Entrée : les options d'un cs.Tip (text, container, arrow, closeBox, subForm, icon, footer, debug, target.tipPosition).
// Sortie : {svg; picture; width; height; side; body; content}. Classe pure : testable sans formulaire.
// SVG -> image : DOM Parse XML variable + SVG EXPORT TO PICTURE (Copy XML data source, nécessaire à
// SVG Find element ID by coordinates pour la case de fermeture et les actions).
// https://developer.4d.com/docs/21-R4/commands/svg-export-to-picture

property options : Object
property fade : Real
property side; position : Text
property metrics : Object

Class constructor($options : Object)
	This.options:=$options
	This.fade:=1
	This.position:=String($options.target.tipPosition)
	If (This.position="")
		This.position:="right-middle"
	End if 
	This.side:=This.arrowSide(This.position)
	This.metrics:={}
	
	// MARK: - API
	
Function render($fade : Real) : Object
	// $fade : 0..1 (opacité globale de l'animation de fondu), 1 si omis
	var $svg : Text
	var $pict : Picture
	If (Count parameters>=1)
		This.fade:=$fade
	End if 
	$svg:=This.svg()
	$pict:=This.toPicture($svg)
	return {svg: $svg; picture: $pict; width: This.metrics.width; height: This.metrics.height; side: This.side; position: This.position; body: This.metrics.body; content: This.metrics.content}
	
Function arrowSide($position : Text) : Text
	// côté de la bulle qui porte la flèche = côté opposé à la position de la bulle
	Case of 
		: ($position="top@")
			return "bottom"
		: ($position="bottom@")
			return "top"
		: ($position="left@")
			return "right"
		Else 
			return "left"
	End case 
	
Function toPicture($svg : Text) : Picture
	var $ref : Text
	var $pict : Picture
	// Try : un SVG invalide ne doit pas ouvrir de dialogue d'erreur (image vide à la place)
	Try
		$ref:=DOM Parse XML variable($svg)
		If (OK=1)
			SVG EXPORT TO PICTURE($ref; $pict; Copy XML data source)
			DOM CLOSE XML($ref)
		End if 
	Catch
		$pict:=$pict*0
	End try
	return $pict
	
Function measure($markup : Text; $maxWidth : Integer) : Object
	// mesure un bloc de texte (balisage textArea déjà échappé) par rendu réel
	var $svg; $w : Text
	var $pict : Picture
	var $width; $height : Integer
	If ($maxWidth>0)
		$w:=String($maxWidth)
	Else 
		$w:="auto"
	End if 
	$svg:="<svg xmlns=\"http://www.w3.org/2000/svg\"><textArea x=\"0\" y=\"0\" width=\""+$w+"\" height=\"auto\" "+This.textStyle(1)+">"+$markup+"</textArea></svg>"
	$pict:=This.toPicture($svg)
	PICTURE PROPERTIES($pict; $width; $height)
	// marge de sécurité : la largeur « auto » du moteur SVG sous-estime le gras/italique des tspan (vu en 21 R4, macOS)
	If (Position("<tspan"; $markup)>0)
		$width:=Round(($width*1.06)+2; 0)
	Else 
		$width:=$width+2
	End if 
	If (($maxWidth>0) && ($width>$maxWidth))
		$width:=$maxWidth
	End if 
	return {width: $width; height: $height}
	
	// MARK: - SVG
	
Function svg() : Text
	var $o; $t; $c; $a; $m; $content; $body; $text : Object
	var $pl; $pt; $pr; $pb; $cr; $bs; $aw; $ah; $cbs; $iconW; $iconH; $gap; $footH; $shadowExtra : Real
	var $bx; $by; $bw; $bh; $W; $H; $cx; $cy; $x; $y; $tw; $th : Real
	var $svg; $markup; $defs; $filter; $path; $rot; $icon; $foot; $cb; $dbg : Text
	var $rich : Boolean
	
	$o:=This.options
	$t:=$o.text
	$c:=$o.container
	$a:=$o.arrow
	
	// contenu : texte (avec titre éventuel) ou sous-formulaire
	$markup:=This.markup()
	$iconW:=0
	$iconH:=0
	$gap:=0
	If ($o.icon#Null)
		If (Picture size($o.icon.picture)>0)
			$iconW:=Num($o.icon.size)
			If ($iconW<=0)
				$iconW:=16
			End if 
			$iconH:=$iconW
			$gap:=8
		End if 
	End if 
	$footH:=0
	If ($o.footer#Null)
		If ($o.footer.actions#Null)
			If ($o.footer.actions.length>0)
				$footH:=Num($t.fontSize)+12
			End if 
		End if 
	End if 
	
	If (This.isSubform())
		$tw:=Num($o.subForm.width)
		$th:=Num($o.subForm.height)
	Else 
		$m:=This.measure($markup; Num($c.maxWidth))
		If ((String($t.rotation)="left") | (String($t.rotation)="right"))
			$tw:=$m.height
			$th:=$m.width
		Else 
			$tw:=$m.width
			$th:=$m.height
		End if 
		If (Num($c.maxHeight)>0)
			If ($th>Num($c.maxHeight))
				$th:=Num($c.maxHeight)
			End if 
		End if 
	End if 
	$content:={textWidth: $tw; textHeight: $th}
	$content.width:=$iconW+$gap+$tw
	$content.height:=$th
	If ($iconH>$content.height)
		$content.height:=$iconH
	End if 
	If ($footH>0)
		$content.height:=$content.height+$footH
		If ($content.width<This.footerMinWidth())
			$content.width:=This.footerMinWidth()
		End if 
	End if 
	
	// boîte : padding, bord, rayon, flèche
	$pl:=Num($c.padding.left)
	$pt:=Num($c.padding.top)
	$pr:=Num($c.padding.right)
	$pb:=Num($c.padding.bottom)
	$cbs:=Num($o.closeBox.size)
	If (Bool($o.closeBox.display))
		// même règle qu'en 1.8 : la case de fermeture a besoin de 2 x size de marge
		If ($pt<($cbs*2))
			$pt:=$cbs*2
		End if 
		If ($pr<($cbs*2))
			$pr:=$cbs*2
		End if 
	End if 
	$cr:=Num($c.cornerRadius)
	// comme en 1.8 : le texte est décalé de padding + rayon d'angle (rendu identique aux bulles 1.8)
	$pl:=$pl+$cr
	$pt:=$pt+$cr
	$pr:=$pr+$cr
	$pb:=$pb+$cr
	$bs:=Num($c.borderSize)
	$aw:=Num($a.width)
	$ah:=Num($a.height)
	$bw:=$content.width+$pl+$pr
	$bh:=$content.height+$pt+$pb
	If ((This.side="top") | (This.side="bottom"))
		If ($bw<(($cr*2)+$aw))
			$bw:=($cr*2)+$aw
		End if 
	Else 
		If ($bh<(($cr*2)+$aw))
			$bh:=($cr*2)+$aw
		End if 
	End if 
	If ($bw<($cr*2))
		$bw:=$cr*2
	End if 
	If ($bh<($cr*2))
		$bh:=$cr*2
	End if 
	
	$shadowExtra:=0
	If (Bool($c.shadowOn))
		$shadowExtra:=Num($c.shadowOffset)+3
	End if 
	
	$bx:=$bs/2
	$by:=$bs/2
	Case of 
		: (This.side="left")
			$bx:=$bx+$ah
		: (This.side="top")
			$by:=$by+$ah
	End case 
	$W:=$bw+$bs+$shadowExtra
	$H:=$bh+$bs+$shadowExtra
	If ((This.side="left") | (This.side="right"))
		$W:=$W+$ah
	Else 
		$H:=$H+$ah
	End if 
	$W:=Round($W+0.49; 0)
	$H:=Round($H+0.49; 0)
	
	$body:={left: $bx; top: $by; width: $bw; height: $bh}
	This.metrics:={width: $W; height: $H; body: $body; content: $content; padding: {left: $pl; top: $pt; right: $pr; bottom: $pb}}
	
	// chemin
	$path:=This.path($bx; $by; $bw; $bh; $cr; $aw; $ah)
	
	$defs:=""
	$filter:=""
	If (Bool($c.shadowOn))
		$defs:="<defs><filter id=\"ajuiTipShadow\" x=\"-20%\" y=\"-20%\" width=\"150%\" height=\"150%\">"+\
			"<feGaussianBlur in=\"SourceAlpha\" stdDeviation=\"2\"/>"+\
			"<feOffset dx=\""+This.n($c.shadowOffset)+"\" dy=\""+This.n($c.shadowOffset)+"\" result=\"offsetblur\"/>"+\
			"<feComponentTransfer><feFuncA type=\"linear\" slope=\"0.4\"/></feComponentTransfer>"+\
			"<feMerge><feMergeNode/><feMergeNode in=\"SourceGraphic\"/></feMerge></filter></defs>"
		$filter:=" filter=\"url(#ajuiTipShadow)\""
	End if 
	
	$svg:="<svg xmlns=\"http://www.w3.org/2000/svg\" width=\""+String($W)+"\" height=\""+String($H)+"\" viewBox=\"0 0 "+String($W)+" "+String($H)+"\">"+$defs
	$svg+="<g id=\"tip\" opacity=\""+This.n(This.fade)+"\">"
	$svg+="<path id=\"bubble\" d=\""+$path+"\" fill=\""+This.xml(String($c.backgroundColor))+"\" fill-opacity=\""+This.n(Num($c.backgroundOpacity)/100)+"\""+\
		" stroke=\""+This.xml(String($c.borderColor))+"\" stroke-opacity=\""+This.n(Num($c.borderOpacity)/100)+"\" stroke-width=\""+This.n($bs)+"\""+\
		" stroke-linejoin=\"round\""+$filter+"/>"
	
	// icône
	$x:=$bx+$pl
	$y:=$by+$pt
	If ($iconW>0)
		$icon:=This.iconHref($o.icon.picture)
		If ($icon#"")
			$svg+="<image id=\"icon\" x=\""+This.n($x)+"\" y=\""+This.n($y)+"\" width=\""+This.n($iconW)+"\" height=\""+This.n($iconH)+"\" xlink:href=\""+$icon+"\" xmlns:xlink=\"http://www.w3.org/1999/xlink\"/>"
		End if 
		$x:=$x+$iconW+$gap
	End if 
	
	// texte
	If (Not(This.isSubform()))
		Case of 
			: (String($t.rotation)="left")
				$rot:=" transform=\"translate("+This.n($x)+","+This.n($y+$th)+") rotate(-90)\""
				$svg+="<g"+$rot+"><textArea id=\"text\" x=\"0\" y=\"0\" width=\""+This.n($th)+"\" height=\""+This.n($tw)+"\" "+This.textStyle(Num($t.opacity)/100)+">"+$markup+"</textArea></g>"
			: (String($t.rotation)="right")
				$rot:=" transform=\"translate("+This.n($x+$tw)+","+This.n($y)+") rotate(90)\""
				$svg+="<g"+$rot+"><textArea id=\"text\" x=\"0\" y=\"0\" width=\""+This.n($th)+"\" height=\""+This.n($tw)+"\" "+This.textStyle(Num($t.opacity)/100)+">"+$markup+"</textArea></g>"
			Else 
				$svg+="<textArea id=\"text\" x=\""+This.n($x)+"\" y=\""+This.n($y)+"\" width=\""+This.n($tw+1)+"\" height=\""+This.n($th)+"\" "+This.textStyle(Num($t.opacity)/100)+">"+$markup+"</textArea>"
		End case 
	End if 
	
	// pied : actions cliquables (tour guidé, boutons)
	If ($footH>0)
		$svg+=This.footerSvg($bx+$pl; $by+$pt+$content.height-$footH; $bw-$pl-$pr; $footH)
	End if 
	
	// case de fermeture (id "closebox", détectée par SVG Find element ID by coordinates)
	If (Bool($o.closeBox.display))
		$cx:=$bx+$bw-$cbs-3
		$cy:=$by+$cbs+3
		$cb:="<g id=\"closebox\">"+\
			"<circle cx=\""+This.n($cx)+"\" cy=\""+This.n($cy)+"\" r=\""+This.n($cbs+2)+"\" fill=\"white\" fill-opacity=\"0.01\"/>"+\
			"<circle cx=\""+This.n($cx)+"\" cy=\""+This.n($cy)+"\" r=\""+This.n($cbs)+"\" fill=\"lightgray\" stroke=\"gray\" stroke-width=\"1\"/>"+\
			"<line x1=\""+This.n($cx-($cbs*0.5))+"\" y1=\""+This.n($cy-($cbs*0.5))+"\" x2=\""+This.n($cx+($cbs*0.5))+"\" y2=\""+This.n($cy+($cbs*0.5))+"\" stroke=\"dimgray\" stroke-width=\""+This.n(1+($cbs/6))+"\" stroke-linecap=\"round\"/>"+\
			"<line x1=\""+This.n($cx-($cbs*0.5))+"\" y1=\""+This.n($cy+($cbs*0.5))+"\" x2=\""+This.n($cx+($cbs*0.5))+"\" y2=\""+This.n($cy-($cbs*0.5))+"\" stroke=\"dimgray\" stroke-width=\""+This.n(1+($cbs/6))+"\" stroke-linecap=\"round\"/>"+\
			"</g>"
		$svg+=$cb
	End if 
	
	If ($o.debug#Null)
		If (Bool($o.debug.showSvgArea))
			$dbg:="<rect x=\""+This.n($bx+$pl)+"\" y=\""+This.n($by+$pt)+"\" width=\""+This.n($content.width)+"\" height=\""+This.n($content.height)+"\" fill=\"none\" stroke=\"red\" stroke-dasharray=\"2\" stroke-opacity=\"0.6\"/>"
			$svg+=$dbg
		End if 
	End if 
	
	$svg+="</g></svg>"
	return $svg
	
Function path($bx : Real; $by : Real; $bw : Real; $bh : Real; $cr : Real; $aw : Real; $ah : Real) : Text
	// contour de la bulle dans le sens horaire, flèche sur This.side
	var $p; $len; $half; $k; $r; $b; $edge : Real
	var $d; $pos : Text
	var $curved : Boolean
	
	$curved:=Bool(This.options.arrow.curved)
	$k:=Num(This.options.arrow.arrowCurve)
	If (($k<=0) | ($k>1))
		$k:=0.9
	End if 
	$half:=$aw/2
	If ((This.side="top") | (This.side="bottom"))
		$len:=$bw
	Else 
		$len:=$bh
	End if 
	$pos:=This.anchorPosition()
	Case of 
		: ($pos="start")
			$p:=$cr+Num(This.options.arrow.offset)+$half
		: ($pos="end")
			$p:=$len-$cr-Num(This.options.arrow.offset)-$half
		Else 
			$p:=$len/2
	End case 
	If ($p<($cr+$half))
		$p:=$cr+$half
	End if 
	If ($p>($len-$cr-$half))
		$p:=$len-$cr-$half
	End if 
	This.metrics.arrow:={side: This.side; along: $p}
	
	$r:=$bx+$bw
	$b:=$by+$bh
	
	$d:="M"+This.n($bx+$cr)+","+This.n($by)
	// haut (gauche -> droite)
	If (This.side="top")
		$d+=This.arrowSegments($bx+$p-$half; $by; $bx+$p; $by-$ah; $bx+$p+$half; $by; $curved; $k; True)
	End if 
	$d+=" L"+This.n($r-$cr)+","+This.n($by)
	$d+=This.arc($cr; $r; $by+$cr)
	// droite (haut -> bas)
	If (This.side="right")
		$d+=This.arrowSegments($r; $by+$p-$half; $r+$ah; $by+$p; $r; $by+$p+$half; $curved; $k; False)
	End if 
	$d+=" L"+This.n($r)+","+This.n($b-$cr)
	$d+=This.arc($cr; $r-$cr; $b)
	// bas (droite -> gauche)
	If (This.side="bottom")
		$d+=This.arrowSegments($bx+$p+$half; $b; $bx+$p; $b+$ah; $bx+$p-$half; $b; $curved; $k; True)
	End if 
	$d+=" L"+This.n($bx+$cr)+","+This.n($b)
	$d+=This.arc($cr; $bx; $b-$cr)
	// gauche (bas -> haut)
	If (This.side="left")
		$d+=This.arrowSegments($bx; $by+$p+$half; $bx-$ah; $by+$p; $bx; $by+$p-$half; $curved; $k; False)
	End if 
	$d+=" L"+This.n($bx)+","+This.n($by+$cr)
	$d+=This.arc($cr; $bx+$cr; $by)
	$d+=" Z"
	return $d
	
Function arrowSegments($x1 : Real; $y1 : Real; $xt : Real; $yt : Real; $x2 : Real; $y2 : Real; $curved : Boolean; $k : Real; $horizontal : Boolean) : Text
	// base1 -> pointe -> base2.
	// courbée : même tracé qu'en 1.8 (AJUI_Tip_drawTipbox) : petit arrondi à la base, côtés droits, pointe arrondie.
	// L'ancienne version 2.0 reliait chaque base à la pointe par une seule quadratique dont le point de contrôle
	// était sur le bord de la bulle : les côtés restaient couchés sur le bord puis montaient droit vers la pointe,
	// d'où une pointe en aiguille (visible dans l'exemple 8, thème modern, arrowCurved vrai).
	var $d : Text
	var $su; $sv; $aw; $ah; $cs; $cw; $ch; $acw; $ach; $mw; $mh; $tw; $th; $sx; $sy : Real
	If (Not($curved))
		$d:=" L"+This.n($x1)+","+This.n($y1)
		$d+=" L"+This.n($xt)+","+This.n($yt)+" L"+This.n($x2)+","+This.n($y2)
		return $d
	End if 
	// repère local : $u le long du bord, dans le sens du tracé ; $v vers la pointe
	If ($horizontal)
		$su:=Choose($x2>=$x1; 1; -1)
		$sv:=Choose($yt>=$y1; 1; -1)
	Else 
		$su:=Choose($y2>=$y1; 1; -1)
		$sv:=Choose($xt>=$x1; 1; -1)
	End if 
	$aw:=Abs($x2-$x1)
	If (Not($horizontal))
		$aw:=Abs($y2-$y1)
	End if 
	$ah:=Abs($yt-$y1)
	If (Not($horizontal))
		$ah:=Abs($xt-$x1)
	End if 
	$cs:=Round($ah*Num(This.options.arrow.cornerCurveStart); 0)
	$cw:=Round(($aw/2)*Num(This.options.arrow.cornerCurveEnd); 0)
	$ch:=Round($ah*Num(This.options.arrow.cornerCurveEnd); 0)
	$acw:=Round((($aw/2)-0.5)*$k; 0)
	$ach:=Round($ah*$k; 0)
	$mw:=$acw-$cw
	$mh:=$ach-$ch
	$tw:=Round(($aw/2)-$acw; 0)
	$th:=$ah-$ach
	
	// comme en 1.8 : l'arrondi de base commence $cs AVANT la base nominale (la 1.8 s'arrête à ay - cornerCurveStart).
	// En partant de la base nominale, le tracé finissait $cs après la base opposée puis revenait en arrière
	// sur le bord : trait de contour en trop, visible sous la flèche droite de « Perso » (Ex02).
	$sx:=$x1-($su*$cs)
	$sy:=$y1-($su*$cs)
	If ($horizontal)
		$sy:=$y1
	Else 
		$sx:=$x1
	End if 
	$d:=" L"+This.n($sx)+","+This.n($sy)
	
	// points (u; v) successifs : une variable par coordonnée (pas de collection : « $u:=[]; $v:=[] » et
	// « $u.push(...); $v.push(...) » donnaient « Erreur de syntaxe / Syntaxe objet invalide » à la compilation)
	var $u0; $u1; $u2; $u3; $u4; $u5; $u6; $u7; $v0; $v1; $v2; $v3; $v4; $v5; $v6; $v7 : Real
	$u0:=$cs
	$v0:=0
	$u1:=$cs+$cw
	$v1:=$ch
	$u2:=$cs+$cw+$mw
	$v2:=$ch+$mh
	$u3:=$cs+$cw+$mw+$tw
	$v3:=$ch+$mh+$th
	$u4:=$cs+$cw+$mw+(2*$tw)
	$v4:=$ch+$mh+$th
	$u5:=$cs+$cw+(2*$mw)+$tw
	$v5:=$ch
	$u6:=$cs+(2*$cw)+(2*$mw)+$tw
	$v6:=0
	$u7:=$cs+(2*$cw)+(2*$mw)+$tw
	$v7:=0
	
	$d+=" Q"+This.lp($sx; $sy; $su; $sv; $u0; $v0; $horizontal)+" "+This.lp($sx; $sy; $su; $sv; $u1; $v1; $horizontal)
	$d+=" L"+This.lp($sx; $sy; $su; $sv; $u2; $v2; $horizontal)
	$d+=" Q"+This.lp($sx; $sy; $su; $sv; $u3; $v3; $horizontal)+" "+This.lp($sx; $sy; $su; $sv; $u4; $v4; $horizontal)
	$d+=" L"+This.lp($sx; $sy; $su; $sv; $u5; $v5; $horizontal)
	$d+=" Q"+This.lp($sx; $sy; $su; $sv; $u6; $v6; $horizontal)+" "+This.lp($sx; $sy; $su; $sv; $u7; $v7; $horizontal)
	$d+=" L"+This.n($x2)+","+This.n($y2)
	return $d
	
Function lp($x1 : Real; $y1 : Real; $su : Real; $sv : Real; $u : Real; $v : Real; $horizontal : Boolean) : Text
	// point du repère local de la flèche -> coordonnées SVG "x,y"
	If ($horizontal)
		return This.n($x1+($su*$u))+","+This.n($y1+($sv*$v))
	End if 
	return This.n($x1+($sv*$v))+","+This.n($y1+($su*$u))
	
Function arc($cr : Real; $x : Real; $y : Real) : Text
	If ($cr<=0)
		return " L"+This.n($x)+","+This.n($y)
	End if 
	return " A"+This.n($cr)+","+This.n($cr)+" 0 0 1 "+This.n($x)+","+This.n($y)
	
Function anchorPosition() : Text
	// position de la flèche le long de son côté : start | center | end (noms 1.8 acceptés)
	var $p : Text
	$p:=String(This.options.arrow.position)
	Case of 
		: (($p="left") | ($p="top") | ($p="start"))
			return "start"
		: (($p="right") | ($p="bottom") | ($p="end"))
			return "end"
		Else 
			return "center"
	End case 
	
	// MARK: - texte
	
Function markup() : Text
	// contenu de la textArea : titre (gras) + texte. Texte brut échappé, ou balisage simple
	// (<b> <i> <u> <br> <span style>, ou texte multistyle 4D <SPAN STYLE=...>) converti en tspan.
	var $t : Object
	var $title; $body : Text
	$t:=This.options.text
	$body:=This.convertText(String($t.value))
	$title:=String($t.title)
	If ($title#"")
		$title:="<tspan font-weight=\"bold\">"+This.convertText($title)+"</tspan>"
		If ($body#"")
			$title+="<tbreak/>"
		End if 
	End if 
	return $title+$body
	
Function convertText($text : Text) : Text
	var $x; $test : Text
	var $ref : Text
	$text:=Replace string($text; "\r\n"; "\r")
	If (This.isRich($text))
		$x:=$text
		$x:=Replace string($x; "&"; "&amp;")
		$x:=Replace string($x; "&amp;amp;"; "&amp;")
		$x:=Replace string($x; "&amp;lt;"; "&lt;")
		$x:=Replace string($x; "&amp;gt;"; "&gt;")
		$x:=Replace string($x; "&amp;quot;"; "&quot;")
		$x:=Replace string($x; "&amp;#"; "&#")
		$x:=Replace string($x; "<SPAN"; "<tspan")
		$x:=Replace string($x; "</SPAN>"; "</tspan>")
		$x:=Replace string($x; "STYLE="; "style=")
		$x:=Replace string($x; "color:"; "fill:")
		$x:=Replace string($x; "<b>"; "<tspan font-weight=\"bold\">")
		$x:=Replace string($x; "</b>"; "</tspan>")
		$x:=Replace string($x; "<i>"; "<tspan font-style=\"italic\">")
		$x:=Replace string($x; "</i>"; "</tspan>")
		$x:=Replace string($x; "<u>"; "<tspan text-decoration=\"underline\">")
		$x:=Replace string($x; "</u>"; "</tspan>")
		$x:=Replace string($x; "<BR/>"; "<tbreak/>")
		$x:=Replace string($x; "<br>"; "<tbreak/>")
		$x:=Replace string($x; "\r"; "<tbreak/>")
		$x:=Replace string($x; "\n"; "<tbreak/>")
		// contrôle : le balisage doit rester du XML valide, sinon on revient au texte brut
		$test:="<svg xmlns=\"http://www.w3.org/2000/svg\"><textArea>"+$x+"</textArea></svg>"
		$ref:=""
		Try
			$ref:=DOM Parse XML variable($test)
		Catch
			$ref:=""
		End try
		If (($ref#"") && (OK=1))
			DOM CLOSE XML($ref)
			return $x
		End if 
	End if 
	$x:=This.xml($text)
	$x:=Replace string($x; "\r"; "<tbreak/>")
	$x:=Replace string($x; "\n"; "<tbreak/>")
	return $x
	
Function isRich($text : Text) : Boolean
	var $tag : Text
	For each ($tag; ["<b>"; "<i>"; "<u>"; "<br"; "<span"])
		If (Position($tag; $text)>0)  // Position est insensible à la casse par défaut
			return True
		End if 
	End for each 
	return False
	
Function textStyle($opacity : Real) : Text
	var $t : Object
	var $s; $align : Text
	$t:=This.options.text
	$s:="font-family=\""+This.xml(cs.TipFonts.me.resolve(String($t.fontName)))+"\" font-size=\""+This.n(Num($t.fontSize))+"\""+\
		" fill=\""+This.xml(String($t.fontColor))+"\" fill-opacity=\""+This.n($opacity)+"\""
	$align:=String($t.align)
	Case of 
		: ($align="center")
			$s+=" text-align=\"center\""
		: (($align="right") | ($align="end"))
			$s+=" text-align=\"end\""
	End case 
	return $s
	
	// MARK: - pied (actions)
	
Function footerMinWidth() : Real
	var $a : Object
	var $w : Real
	$w:=0
	For each ($a; This.options.footer.actions)
		$w:=$w+(Length(String($a.label))*Num(This.options.text.fontSize)*0.62)+16
	End for each 
	return $w
	
Function footerSvg($x : Real; $y : Real; $w : Real; $h : Real) : Text
	// chaque action est un <text id="action_<id>"> : un clic renvoie cet id (SVG Find element ID by coordinates)
	var $a : Object
	var $svg; $anchor; $color : Text
	var $xl; $xr; $base; $fs : Real
	$fs:=Num(This.options.text.fontSize)
	$color:=String(This.options.footer.color)
	If ($color="")
		$color:=String(This.options.text.fontColor)
	End if 
	$base:=$y+$h-4
	$xl:=$x
	$xr:=$x+$w
	$svg:="<line x1=\""+This.n($x)+"\" y1=\""+This.n($y+3)+"\" x2=\""+This.n($x+$w)+"\" y2=\""+This.n($y+3)+"\" stroke=\""+This.xml($color)+"\" stroke-opacity=\"0.25\" stroke-width=\"1\"/>"
	For each ($a; This.options.footer.actions)
		If (String($a.align)="left")
			$svg+="<text id=\"action_"+This.xml(String($a.id))+"\" x=\""+This.n($xl)+"\" y=\""+This.n($base)+"\" "+This.footerStyle($a; $color)+">"+This.xml(String($a.label))+"</text>"
			$xl:=$xl+(Length(String($a.label))*$fs*0.62)+16
		Else 
			$svg+="<text id=\"action_"+This.xml(String($a.id))+"\" x=\""+This.n($xr)+"\" y=\""+This.n($base)+"\" text-anchor=\"end\" "+This.footerStyle($a; $color)+">"+This.xml(String($a.label))+"</text>"
			$xr:=$xr-(Length(String($a.label))*$fs*0.62)-16
		End if 
	End for each 
	return $svg
	
Function footerStyle($action : Object; $color : Text) : Text
	var $weight : Text
	$weight:="normal"
	If (Bool($action.primary))
		$weight:="bold"
	End if 
	return "font-family=\""+This.xml(cs.TipFonts.me.resolve(String(This.options.text.fontName)))+"\" font-size=\""+This.n(Num(This.options.text.fontSize))+"\" font-weight=\""+$weight+"\" fill=\""+This.xml($color)+"\""
	
	// MARK: - outils
	
Function isSubform() : Boolean
	If (This.options.subForm=Null)
		return False
	End if 
	return (String(This.options.subForm.name)#"") && (Num(This.options.subForm.width)>0) && (Num(This.options.subForm.height)>0)
	
Function iconHref($pict : Picture) : Text
	var $blob : Blob
	var $b64 : Text
	PICTURE TO BLOB($pict; $blob; ".png")
	If (BLOB size($blob)=0)
		return ""
	End if 
	BASE64 ENCODE($blob; $b64)
	return "data:image/png;base64,"+$b64
	
Function n($value : Real) : Text
	// nombre pour le XML : toujours un point décimal (String(...; "&xml"))
	return String(Round($value; 2); "&xml")
	
Function xml($text : Text) : Text
	$text:=Replace string($text; "&"; "&amp;")
	$text:=Replace string($text; "<"; "&lt;")
	$text:=Replace string($text; ">"; "&gt;")
	$text:=Replace string($text; "\""; "&quot;")
	return $text
