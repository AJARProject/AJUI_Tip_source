// ----------------------------------------------------
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
// cs.AJUI_Tip.Tip — bulle d'aide dessinée en SVG à côté d'un objet de formulaire.
// API 2.0 : configuration par objet ou chaînage ; API 1.8 conservée (accesseurs getter/setter en bas de fichier).
//
//   cs.AJUI_Tip.Tip.new("btnSave"; "Enregistre le document").show()
//   cs.AJUI_Tip.Tip.new({target: "email"; text: "Adresse invalide"; theme: "error"; position: "right"}).show()
//
// Prérequis du formulaire hôte : un objet sous-formulaire nommé "AJUI_Tip_sf" (page 1, dernier objet = au premier plan ; formulaire multipage : AJUI_Tip_sf_page<N> par page, ou page 0 mais sous les objets),
// invisible, sans bordure ni barres de défilement. Chaque bulle en est une copie (OBJECT DUPLICATE)
// qui affiche le formulaire partagé du composant "AJUI_Tip_container".
// Le conteneur reçoit la bulle comme valeur liée (OBJECT SET VALUE) et anime seul (SET TIMER dans le
// sous-formulaire) : plus de workers, de DELAY PROCESS ni de Storage comme en 1.8.

property global; text; target; container; arrow; closeBox; subForm; animation; debug; footer : Object
property icon : Object
property failImport : Boolean
property templateName : Text
property _state : Object

Class constructor($param1 : Variant; $param2 : Text)
	var $template : Object
	This.failImport:=False
	This.templateName:=""
	This._state:={displayed: False; window: 0; objectName: ""; placeholder: "AJUI_Tip_sf"; render: Null; renderKey: ""; \
		phase: ""; startMs: 0; showMs: 0; pictOffset: {x: 0; y: 0}; handlers: {}; owner: Null; attached: 0; frames: 0; lastOpacity: 1; lastError: ""}
	This._defaults()
	If (cs.TipThemes.me.defaultTheme#"")
		This.theme(cs.TipThemes.me.defaultTheme)
	End if 
	Case of 
		: (Value type($param1)=Is text)
			This.target.name:=$param1
			If (Count parameters>=2)
				This.text.value:=$param2
			End if 
		: (Value type($param1)=Is object)
			If ($param1.templateName#Null)
				// compatibilité 1.8 : {templateName; templatePath}
				$template:=This._readTemplate(String($param1.templateName); String($param1.templatePath))
				This.failImport:=Bool($template.failImport)
				If (Not(This.failImport))
					This._merge(This; $template)
					This.templateName:=String($param1.templateName)
				End if 
			Else 
				This.configure($param1)
			End if 
	End case 
	If (String(This.global.name)="")
		This.global.name:=cs.TipRegistry.me.nextName()
	End if 
	
	// MARK: - API 2.0
	
Function configure($config : Object) : cs.Tip
	// clés « à plat » (target, text, title, position, theme, style, duration, closeBox, icon, actions, on...)
	// ou structure 1.8 (global, text, target, container, arrow, closeBox, subForm, animation, debug)
	var $key : Text
	If ($config=Null)
		return This
	End if 
	If (Value type($config.theme)=Is text)
		This.theme($config.theme)
	End if 
	If (Value type($config.style)=Is object)
		This.style($config.style)
	End if 
	For each ($key; ["global"; "container"; "animation"; "debug"; "subForm"; "footer"])
		If (Value type($config[$key])=Is object)
			This._merge(This[$key]; $config[$key])
		End if 
	End for each 
	Case of 
		: (Value type($config.target)=Is text)
			This.target.name:=$config.target
		: (Value type($config.target)=Is object)
			This._merge(This.target; $config.target)
	End case 
	Case of 
		: (Value type($config.text)=Is text)
			This.text.value:=$config.text
		: (Value type($config.text)=Is object)
			This._merge(This.text; $config.text)
	End case 
	If (Value type($config.label)=Is text)
		This.text.value:=$config.label
	End if 
	If (Value type($config.title)=Is text)
		This.text.title:=$config.title
	End if 
	If (Value type($config.arrow)=Is object)
		This.arrowStyle($config.arrow)
	End if 
	Case of 
		: (Value type($config.closeBox)=Is boolean)
			This.closeBox.display:=$config.closeBox
		: (Value type($config.closeBox)=Is object)
			This._merge(This.closeBox; $config.closeBox)
	End case 
	If (Value type($config.position)=Is text)
		This.position($config.position)
	End if 
	If (Value type($config.name)=Is text)
		This.global.name:=$config.name
	End if 
	If (Value type($config.duration)=Is real)
		This.global.tipDuration:=$config.duration
	End if 
	If (Value type($config.maxWidth)=Is real)
		This.container.maxWidth:=$config.maxWidth
	End if 
	If (Value type($config.autoPosition)=Is boolean)
		This.container.autoPosition:=$config.autoPosition
	End if 
	Case of 
		: (Value type($config.fade)=Is boolean)
			This.fade($config.fade; $config.fade; 250; 250)
		: (Value type($config.fade)=Is real)
			This.fade(True; True; $config.fade; $config.fade)
	End case 
	If (Value type($config.placeholder)=Is text)
		This._state.placeholder:=$config.placeholder
	End if 
	If (Value type($config.at)=Is object)
		This.at(Num($config.at.left); Num($config.at.top); Num($config.at.right); Num($config.at.bottom))
	End if 
	If (Value type($config.icon)=Is picture)
		This.withIcon($config.icon)
	End if 
	If (Value type($config.actions)=Is collection)
		This.withActions($config.actions)
	End if 
	If (Value type($config.on)=Is object)
		For each ($key; $config.on)
			This.on($key; $config.on[$key])
		End for each 
	End if 
	return This
	
Function theme($name : Text) : cs.Tip
	// thèmes fournis : classic (1.8), light, dark, info, success, warning, error, modern ; ou cs.AJUI_Tip.TipThemes.me.add()
	var $style : Object
	$style:=cs.TipThemes.me.get($name)
	If ($style#Null)
		This.style($style)
	End if 
	return This
	
Function style($style : Object) : cs.Tip
	// raccourcis : background, backgroundOpacity, border, borderSize, borderOpacity, radius, color, font, fontSize,
	// textOpacity, align, padding, shadow, shadowOffset, maxWidth, maxHeight, arrowWidth, arrowHeight, arrowCurved, linkColor, opacity
	var $key : Text
	var $v : Variant
	If ($style=Null)
		return This
	End if 
	For each ($key; $style)
		$v:=$style[$key]
		Case of 
			: (($key="background") | ($key="backgroundColor"))
				This.container.backgroundColor:=String($v)
			: ($key="backgroundOpacity")
				This.container.backgroundOpacity:=Num($v)
			: (($key="border") | ($key="borderColor"))
				This.container.borderColor:=String($v)
			: ($key="borderOpacity")
				This.container.borderOpacity:=Num($v)
			: (($key="borderSize") | ($key="borderWidth"))
				This.container.borderSize:=Num($v)
			: (($key="radius") | ($key="cornerRadius"))
				This.container.cornerRadius:=Num($v)
			: (($key="color") | ($key="fontColor"))
				This.text.fontColor:=String($v)
			: (($key="font") | ($key="fontName"))
				This.text.fontName:=String($v)
			: ($key="fontSize")
				This.text.fontSize:=Num($v)
			: ($key="textOpacity")
				This.text.opacity:=Num($v)
			: ($key="align")
				This.text.align:=String($v)
			: ($key="padding")
				If (Value type($v)=Is object)
					This._merge(This.container.padding; $v)
				Else 
					This.container.padding:={left: Num($v); top: Num($v); right: Num($v); bottom: Num($v)}
				End if 
			: ($key="shadow")
				This.container.shadowOn:=Bool($v)
			: ($key="shadowOffset")
				This.container.shadowOffset:=Num($v)
			: ($key="maxWidth")
				This.container.maxWidth:=Num($v)
			: ($key="maxHeight")
				This.container.maxHeight:=Num($v)
			: ($key="arrowWidth")
				This.arrow.width:=Num($v)
			: ($key="arrowHeight")
				This.arrow.height:=Num($v)
			: ($key="arrowCurved")
				This.arrow.curved:=Bool($v)
			: ($key="linkColor")
				This.footer.color:=String($v)
			: ($key="opacity")
				This.globalOpacity(Num($v))
		End case 
	End for each 
	return This._changed()
	
Function arrowStyle($arrow : Object) : cs.Tip
	// {width; height; position: start|center|end (ou left/right/top/bottom/middle); offset; curved; curve}
	If ($arrow#Null)
		This._merge(This.arrow; $arrow)
		If ($arrow.curve#Null)
			This.arrow.arrowCurve:=Num($arrow.curve)
		End if 
	End if 
	return This._changed()
	
Function at($left : Integer; $top : Integer; $right : Integer; $bottom : Integer) : cs.Tip
	// cible = rectangle (coordonnées du formulaire) au lieu d'un objet : cellule de listbox, zone d'image...
	This.target.name:=""
	This.target.coordinate:={left: $left; top: $top; right: $right; bottom: $bottom}
	return This._changed()
	
Function duration($ms : Integer) : cs.Tip
	This.global.tipDuration:=$ms
	return This
	
Function withTitle($title : Text) : cs.Tip
	This.text.title:=$title
	return This._changed()
	
Function withIcon($picture : Picture; $size : Integer) : cs.Tip
	This.icon:={picture: $picture; size: 16}
	If (Count parameters>=2)
		This.icon.size:=$size
	End if 
	return This._changed()
	
Function withActions($actions : Collection) : cs.Tip
	// [{id: "next"; label: "Suivant ›"; align: "right"; primary: True}; ...] : un clic appelle on("action")
	This.footer.actions:=$actions
	return This._changed()
	
Function content($formName : Text; $width : Integer; $height : Integer) : cs.Tip
	// expérimental : formulaire projet affiché dans la bulle (voir README, limites des composants)
	This.subForm:={name: $formName; width: $width; height: $height}
	return This._changed()
	
Function on($event : Text; $handler : 4D.Function) : cs.Tip
	// événements : show, hide, close (case de fermeture), action (id de l'action en $1, la bulle en $2)
	This._state.handlers[$event]:=$handler
	return This
	
Function placeholder($objectName : Text) : cs.Tip
	This._state.placeholder:=$objectName
	return This
	
Function autoPosition($auto : Boolean) : cs.Tip
	This.container.autoPosition:=$auto
	return This._changed()
	
Function blink($number : Integer; $duration : Integer) : cs.Tip
	This.animation.blink.number:=$number
	If (Count parameters>=2)
		This.animation.blink.duration:=$duration
	End if 
	return This
	
Function jump($number : Integer; $offset : Integer; $duration : Integer) : cs.Tip
	This.animation.jump.number:=$number
	If (Count parameters>=2)
		This.animation.jump.offset:=$offset
	End if 
	If (Count parameters>=3)
		This.animation.jump.duration:=$duration
	End if 
	return This._changed()
	
Function fade($in : Boolean; $out : Boolean; $msIn : Integer; $msOut : Integer) : cs.Tip
	This.animation.fade.in:=$in
	This.animation.fade.out:=$out
	If (Count parameters>=3)
		This.animation.fade.timer.in:=$msIn
	End if 
	If (Count parameters>=4)
		This.animation.fade.timer.out:=$msOut
	End if 
	return This
	
Function showFor($ms : Integer) : cs.Tip
	This.global.tipDuration:=$ms
	return This.show()
	
Function toggle() : cs.Tip
	If (This._state.displayed)
		return This.hide()
	End if 
	return This.show()
	
Function get isVisible() : Boolean
	return Bool(This._state.displayed)
	
Function get objectName() : Text
	// nom de l'objet sous-formulaire créé dans le formulaire hôte
	return "AJUI_Tip_sf_"+String(This.global.name)
	
Function get lastError() : Text
	return String(This._state.lastError)
	
Function render() : Picture
	// la bulle comme image (pour une listbox, un export PNG, un e-mail...)
	return This._render(True).picture
	
Function svg() : Text
	return This._render(True).svg
	
Function toObject() : Object
	// options sérialisables (modèle JSON), sans l'état d'exécution ni l'icône
	return OB Copy({global: This.global; text: This.text; target: This.target; container: This.container; arrow: This.arrow; \
		closeBox: This.closeBox; subForm: This.subForm; animation: This.animation; debug: This.debug; footer: This.footer})
	
	// MARK: affichage
	
Function show() : cs.Tip
	var $ph; $name : Text
	var $rect : Object
	This._state.window:=Current form window
	$ph:=This._findPlaceholder()
	If ($ph="")
		This._state.lastError:="placeholder"
		throw({componentSignature: "AJTP"; errCode: 1; deferred: True; \
			message: Choose(Localized string("ajui_tip_placeholder_missing")#""; Localized string("ajui_tip_placeholder_missing"); "AJUI_Tip: the form must contain a subform object named “{name}” (page 1, in front)."); name: This._state.placeholder})
		return This
	End if 
	$name:=This.objectName
	If (OBJECT Get type(*; $name)=Object type unknown)
		OBJECT DUPLICATE(*; $ph; $name)
		OBJECT SET SUBFORM(*; $name; "AJUI_Tip_container")
	End if 
	This._state.objectName:=$name
	$rect:=This._layout()
	OBJECT SET COORDINATES(*; $name; $rect.left; $rect.top; $rect.right; $rect.bottom)
	This._state.showMs:=Milliseconds
	This._state.startMs:=This._state.showMs
	If (Bool(This.animation.fade.in) && (Num(This.animation.fade.timer.in)>0))
		This._state.phase:="in"
	Else 
		This._state.phase:="shown"
	End if 
	This._state.displayed:=True
	cs.TipRegistry.me.add(This)
	OBJECT SET VISIBLE(*; $name; True)
	OBJECT SET VALUE($name; This)  // -> On Load / On Bound Variable Change dans AJUI_Tip_container
	This._fire("show"; Null)
	return This
	
Function hide() : cs.Tip
	If (Not(Bool(This._state.displayed)))
		return This
	End if 
	If (Bool(This.animation.fade.out) && (Num(This.animation.fade.timer.out)>0) && (OBJECT Get type(*; This._state.objectName)#Object type unknown))
		This._state.phase:="out"
		This._state.startMs:=Milliseconds
		OBJECT SET VALUE(This._state.objectName; This)  // le conteneur joue le fondu puis appelle _dispatch("hide")
	Else 
		This._hideNow()
	End if 
	return This
	
Function destroy()
	// cache la bulle et oublie ses gestionnaires (l'objet dupliqué reste, invisible, jusqu'à la fermeture du formulaire)
	This._hideNow()
	This._state.handlers:={}
	This._state.owner:=Null
	cs.TipRegistry.me.remove(This)
	
	// MARK: - interne (appelé par le conteneur, TipTour, TipGroup)
	
Function _hideNow()
	If (This._state.objectName#"")
		OBJECT SET VISIBLE(*; This._state.objectName; False)
	End if 
	If (Bool(This._state.displayed))
		This._state.displayed:=False
		This._state.phase:=""
		cs.TipRegistry.me.remove(This)
		This._fire("hide"; Null)
	End if 
	
Function _dispatch($what : Text)
	// exécuté dans le contexte du formulaire de la fenêtre (CALL FORM depuis le conteneur)
	Case of 
		: ($what="hide")
			This._hideNow()
		: ($what="closebox")
			This._hideNow()
			If (This._state.owner#Null)
				This._state.owner._onAction("close"; This)
			End if 
			This._fire("close"; Null)
		: ($what="action_@")
			If (This._state.owner#Null)
				This._state.owner._onAction(Substring($what; 8); This)
			Else 
				This._fire("action"; Substring($what; 8))
			End if 
	End case 
	
Function _fire($event : Text; $arg : Variant)
	var $h : 4D.Function
	$h:=This._state.handlers[$event]
	If ($h#Null)
		$h.call(Null; $arg; This)
	End if 
	
Function _changed() : cs.Tip
	// 1.8 « autoRebuild » : réaffiche une bulle visible quand une option change
	If (Bool(This._state.displayed) && Bool(This.global.autoRebuild))
		This.show()
	End if 
	return This
	
Function _render($force : Boolean) : Object
	// rendu mis en cache tant que les options ne changent pas (clé = JSON des options)
	var $key : Text
	$key:=JSON Stringify(This.toObject())
	If ((Not($force)) && ($key=This._state.renderKey) && (This._state.render#Null) && (This.icon=Null))
		return This._state.render
	End if 
	This._state.render:=cs.TipRenderer.new(This).render(1)
	This._state.renderKey:=$key
	return This._state.render
	
Function _findPlaceholder() : Text
	var $name : Text
	var $page : Integer
	$name:=This._state.placeholder
	If (OBJECT Get type(*; $name)#Object type unknown)
		return $name
	End if 
	// convention 1.8 : AJUI_Tip_sf_page2, AJUI_Tip_sf_page3...
	$page:=FORM Get current page
	If (OBJECT Get type(*; $name+"_page"+String($page))#Object type unknown)
		return $name+"_page"+String($page)
	End if 
	return ""
	
Function _targetRect() : Object
	var $l; $t; $r; $b : Integer
	If (String(This.target.name)#"")
		If (OBJECT Get type(*; This.target.name)#Object type unknown)
			OBJECT GET COORDINATES(*; This.target.name; $l; $t; $r; $b)
			This.target.coordinate:={left: $l; top: $t; right: $r; bottom: $b}
		End if 
	End if 
	return This.target.coordinate
	
Function _layout() : Object
	// rendu + position (avec retournement automatique) + agrandissement pour l'animation « jump »
	var $render; $target; $rect; $bounds : Object
	var $pos; $flipped; $arrowPos : Text
	var $off : Real
	var $found : Boolean
	$target:=This._targetRect()
	$render:=This._render(False)
	$rect:=This.placeRect($render.width; $render.height; $target; This.target.tipPosition)
	If (Bool(This.container.autoPosition))
		$bounds:=This._bounds()
		If ($bounds#Null)
			If (Not(This.fits($rect; $bounds)))
				// essaie les autres alignements du même côté, puis le côté opposé ; sinon garde la position demandée
				$pos:=This.target.tipPosition
				$arrowPos:=This.arrow.position
				$found:=False
				For each ($flipped; This.autoCandidates($pos)) Until ($found)
					This.target.tipPosition:=$flipped
					This.arrow.position:=This.arrowFor($flipped)
					$render:=This._render(False)
					$rect:=This.placeRect($render.width; $render.height; $target; $flipped)
					$found:=This.fits($rect; $bounds)
				End for each 
				If (Not($found))
					This.target.tipPosition:=$pos
					This.arrow.position:=$arrowPos
					$render:=This._render(False)
					$rect:=This.placeRect($render.width; $render.height; $target; $pos)
				End if 
			End if 
		End if 
	End if 
	This._state.pictOffset:={x: 0; y: 0}
	If (Num(This.animation.jump.number)>0)
		$off:=Num(This.animation.jump.offset)
		Case of 
			: (This.target.tipPosition="top@")
				$rect.top:=$rect.top-$off
				This._state.pictOffset.y:=$off
			: (This.target.tipPosition="bottom@")
				$rect.bottom:=$rect.bottom+$off
			: (This.target.tipPosition="left@")
				$rect.left:=$rect.left-$off
				This._state.pictOffset.x:=$off
			Else 
				$rect.right:=$rect.right+$off
		End case 
	End if 
	This._state.rect:=$rect
	return $rect
	
Function _bounds() : Object
	// zone visible de la fenêtre, en coordonnées du formulaire courant
	var $l; $t; $r; $b; $x; $y : Integer
	If (This._state.window=0)
		return Null
	End if 
	GET WINDOW RECT($l; $t; $r; $b; This._state.window)
	$x:=0
	$y:=0
	CONVERT COORDINATES($x; $y; XY Current window; XY Current form)
	return {left: $x; top: $y; right: $x+($r-$l); bottom: $y+($b-$t)}
	
	// MARK: géométrie (pure, testée sans formulaire)
	
Function placeRect($width : Real; $height : Real; $target : Object; $position : Text) : Object
	// mêmes règles qu'en 1.8 (AJUI_Tip_buildTip) : marge = écart cible/bulle, offset = décalage le long du bord
	var $l; $t; $r; $b; $off; $x; $y : Real
	var $m : Object
	$l:=Num($target.left)
	$t:=Num($target.top)
	$r:=Num($target.right)
	$b:=Num($target.bottom)
	$off:=Num(This.target.offset)
	$m:=This.target.margin
	Case of 
		: ($position="top-left")
			$x:=$l+$off
			$y:=$t-Num($m.top)-$height
		: ($position="top-center")
			$x:=$l+(($r-$l)/2)-($width/2)
			$y:=$t-Num($m.top)-$height
		: ($position="top-right")
			$x:=$r+$off-$width
			$y:=$t-Num($m.top)-$height
		: ($position="bottom-left")
			$x:=$l+$off
			$y:=$b+Num($m.bottom)
		: ($position="bottom-center")
			$x:=$l+(($r-$l)/2)-($width/2)
			$y:=$b+Num($m.bottom)
		: ($position="bottom-right")
			$x:=$r+$off-$width
			$y:=$b+Num($m.bottom)
		: ($position="left-top")
			$x:=$l-$width-Num($m.left)
			$y:=$t+$off
		: ($position="left-middle")
			$x:=$l-$width-Num($m.left)
			$y:=$t+(($b-$t)/2)-($height/2)
		: ($position="left-bottom")
			$x:=$l-$width-Num($m.left)
			$y:=$b+$off-$height
		: ($position="right-top")
			$x:=$r+Num($m.right)
			$y:=$t+$off
		: ($position="right-bottom")
			$x:=$r+Num($m.right)
			$y:=$b+$off-$height
		Else   // right-middle
			$x:=$r+Num($m.right)
			$y:=$t+(($b-$t)/2)-($height/2)
	End case 
	$x:=Round($x; 0)
	$y:=Round($y; 0)
	return {left: $x; top: $y; right: $x+$width; bottom: $y+$height}
	
Function fits($rect : Object; $bounds : Object) : Boolean
	return ($rect.left>=$bounds.left) && ($rect.top>=$bounds.top) && ($rect.right<=$bounds.right) && ($rect.bottom<=$bounds.bottom)
	
Function autoCandidates($position : Text) : Collection
	// positions de repli : même côté (autres alignements), puis côté opposé (3 alignements)
	var $side; $opp; $a : Text
	var $aligns; $out : Collection
	$side:=Split string($position; "-")[0]
	$opp:=Split string(This.flipPosition($position); "-")[0]
	If (($side="top") | ($side="bottom"))
		$aligns:=["center"; "left"; "right"]
	Else 
		$aligns:=["middle"; "top"; "bottom"]
	End if 
	$out:=[]
	For each ($a; $aligns)
		If (($side+"-"+$a)#$position)
			$out.push($side+"-"+$a)
		End if 
	End for each 
	For each ($a; $aligns)
		$out.push($opp+"-"+$a)
	End for each 
	return $out
	
Function arrowFor($position : Text) : Text
	// alignement de flèche par défaut pour une position (règle 1.8)
	Case of 
		: (($position="@-left") | ($position="@-top"))
			return "start"
		: (($position="@-right") | ($position="@-bottom"))
			return "end"
	End case 
	return "center"
	
Function flipPosition($position : Text) : Text
	var $parts : Collection
	$parts:=Split string($position; "-")
	Case of 
		: ($parts[0]="top")
			$parts[0]:="bottom"
		: ($parts[0]="bottom")
			$parts[0]:="top"
		: ($parts[0]="left")
			$parts[0]:="right"
		: ($parts[0]="right")
			$parts[0]:="left"
	End case 
	return $parts.join("-")
	
Function normalizePosition($position : Text) : Text
	Case of 
		: ($position="top")
			return "top-center"
		: ($position="bottom")
			return "bottom-center"
		: ($position="left")
			return "left-middle"
		: ($position="right")
			return "right-middle"
		: (["top-left"; "top-center"; "top-right"; "bottom-left"; "bottom-center"; "bottom-right"; "left-top"; "left-middle"; "left-bottom"; "right-top"; "right-middle"; "right-bottom"].indexOf($position)>=0)
			return $position
	End case 
	return ""
	
	// MARK: animation (exécuté dans le sous-formulaire AJUI_Tip_container)
	
Function _attach()
	// On Load / On Bound Variable Change du conteneur : contexte = le sous-formulaire
	var $r : Object
	This._state.attached:=Num(This._state.attached)+1
	$r:=This._state.render
	If ($r=Null)
		return 
	End if 
	This._state.lastOpacity:=-1
	If (This._state.phase="")
		OBJECT SET VISIBLE(*; "pict"; False)
		SET TIMER(0)
		return 
	End if 
	This._tick()
	
Function _tick()
	var $f; $r : Object
	var $pict : Picture
	var $w; $h : Integer
	This._state.frames:=Num(This._state.frames)+1
	$r:=This._state.render
	$f:=This.frame(Milliseconds)
	If ($f.opacity#This._state.lastOpacity)
		If ($f.opacity>=1)
			$pict:=$r.picture
		Else 
			$pict:=cs.TipRenderer.new(This).toPicture(Replace string($r.svg; "<g id=\"tip\" opacity=\"1\">"; "<g id=\"tip\" opacity=\""+String(Round($f.opacity; 2); "&xml")+"\">"))
		End if 
		OBJECT SET VALUE("pict"; $pict)
		This._state.lastOpacity:=$f.opacity
	End if 
	$w:=$r.width
	$h:=$r.height
	OBJECT SET COORDINATES(*; "pict"; $f.dx; $f.dy; $f.dx+$w; $f.dy+$h)
	OBJECT SET VISIBLE(*; "pict"; $f.visible)
	SET TIMER($f.timer)
	If ($f.request="hide")
		OBJECT SET VISIBLE(*; "pict"; False)
		SET TIMER(0)
		CALL FORM(This._state.window; Formula($1._dispatch($2)); This; "hide")
	End if 
	
Function _onClick($id : Text)
	// clic sur l'image de la bulle (contexte du sous-formulaire)
	Case of 
		: ($id="closebox")
			OBJECT SET VISIBLE(*; "pict"; False)
			SET TIMER(0)
			CALL FORM(This._state.window; Formula($1._dispatch($2)); This; "closebox")
		: ($id="action_@")
			CALL FORM(This._state.window; Formula($1._dispatch($2)); This; $id)
	End case 
	
Function frame($now : Real) : Object
	// état d'animation à l'instant $now (ms) : {opacity; visible; dx; dy; timer (ticks, 0 = arrêt); request}
	// pur : testé sans formulaire
	var $f; $a : Object
	var $e; $s; $d; $cycle; $total; $disp; $frac; $wait : Real
	var $anim : Boolean
	var $ticks : Integer
	$a:=This.animation
	$f:={opacity: 1; visible: True; dx: Num(This._state.pictOffset.x); dy: Num(This._state.pictOffset.y); timer: 0; request: ""}
	$anim:=False
	$e:=$now-Num(This._state.startMs)
	$s:=$now-Num(This._state.showMs)
	Case of 
		: (This._state.phase="in")
			$d:=Num($a.fade.timer.in)
			If ($e<$d)
				$f.opacity:=$e/$d
				$anim:=True
			Else 
				This._state.phase:="shown"
				This._state.startMs:=$now
			End if 
		: (This._state.phase="out")
			$d:=Num($a.fade.timer.out)
			If ($e<$d)
				$f.opacity:=1-($e/$d)
				$anim:=True
			Else 
				$f.opacity:=0
				$f.request:="hide"
			End if 
	End case 
	If (Bool($a.isActive) && (This._state.phase#"out"))
		// clignotement : number cycles de duration ms, visible pendant on % du cycle
		$cycle:=Num($a.blink.duration)
		$total:=Num($a.blink.number)*$cycle
		If (($cycle>0) && ($s<$total))
			$f.visible:=(($s-($cycle*Int($s/$cycle)))<(($cycle*Num($a.blink.on))/100))
			$anim:=True
		End if 
		// saut : number aller-retours de duration ms, amplitude offset, loin de la cible
		$cycle:=Num($a.jump.duration)
		$total:=Num($a.jump.number)*$cycle
		If (($cycle>0) && ($s<$total))
			$frac:=($s-($cycle*Int($s/$cycle)))/$cycle
			$disp:=Round(Num($a.jump.offset)*Sin(Pi*$frac); 0)
			Case of 
				: (This.target.tipPosition="top@")
					$f.dy:=$f.dy-$disp
				: (This.target.tipPosition="bottom@")
					$f.dy:=$f.dy+$disp
				: (This.target.tipPosition="left@")
					$f.dx:=$f.dx-$disp
				Else 
					$f.dx:=$f.dx+$disp
			End case 
			$anim:=True
		End if 
	End if 
	// durée d'affichage
	If ((Num(This.global.tipDuration)>0) && (This._state.phase="shown") && ($f.request=""))
		$wait:=Num(This.global.tipDuration)
		If (Bool($a.fade.in))
			$wait:=$wait+Num($a.fade.timer.in)
		End if 
		If ($s>=$wait)
			If (Bool($a.fade.out) && (Num($a.fade.timer.out)>0))
				This._state.phase:="out"
				This._state.startMs:=$now
				$anim:=True
			Else 
				$f.request:="hide"
			End if 
		End if 
	End if 
	$ticks:=Round(60/Num($a.refresh); 0)
	If ($ticks<1)
		$ticks:=1
	End if 
	Case of 
		: ($f.request#"")
			$f.timer:=0
		: ($anim)
			$f.timer:=$ticks
		: ((Num(This.global.tipDuration)>0) && (This._state.phase="shown"))
			$f.timer:=6  // attente de la fin de la durée : 10 contrôles par seconde
		Else 
			$f.timer:=0
	End case 
	return $f
	
	// MARK: modèles JSON (compatibles 1.8)
	
Function export($templateName : Text; $folderPath : Text) : cs.Tip
	// écrit le modèle dans Resources/AJUI_Tip_Templates de l'hôte, ou dans $folderPath (chemin plateforme)
	var $folder : 4D.Folder
	var $name : Text
	var $o : Object
	If ($templateName="")
		return This
	End if 
	$name:=Replace string($templateName; ".json"; "")
	If ((Count parameters>=2) && ($folderPath#""))
		$folder:=Folder($folderPath; fk platform path)
	Else 
		$folder:=Folder(fk resources folder; *).folder("AJUI_Tip_Templates")
	End if 
	$folder.create()
	$o:=This.toObject()
	$o.templateName:=$name
	This.templateName:=$name
	$folder.file($name+".json").setText(JSON Stringify($o; *))
	return This
	
Function _readTemplate($templateName : Text; $templatePath : Text) : Object
	var $file : 4D.File
	var $base; $sub : 4D.Folder
	var $name; $fileName : Text
	var $o : Object
	$name:=Replace string($templateName; ".json"; "")
	$fileName:=$name+".json"
	Case of 
		: ($templatePath="")
			$base:=Folder(fk resources folder; *).folder("AJUI_Tip_Templates")
		: ($templatePath="#@")
			$base:=Folder(Replace string($templatePath; "#"; Folder(fk resources folder; *).platformPath; 1); fk platform path)
		Else 
			$base:=Folder($templatePath; fk platform path)
	End case 
	$sub:=$base.folder($name)
	If ($sub.file($fileName).exists)
		$file:=$sub.file($fileName)
	Else 
		$file:=$base.file($fileName)
	End if 
	If (Not($file.exists))
		This._state.lastError:="template not found: "+$file.platformPath
		return {failImport: True}
	End if 
	Try
		$o:=JSON Parse($file.getText())
	Catch
		$o:=Null
	End try
	If ($o=Null)
		return {failImport: True}
	End if 
	$o.failImport:=False
	return $o
	
	// MARK: valeurs par défaut (identiques à 1.8)
	
Function _defaults()
	This.global:={name: ""; tipDuration: 0; autoRebuild: False}
	This.text:={value: ""; title: ""; rotation: ""; fontSize: 11; fontName: "Arial,Helvetica,MS Sans Serif"; fontColor: "gray"; opacity: 100; align: ""}
	This.target:={name: ""; tipPosition: "right-middle"; offset: 0; \
		coordinate: {left: 0; top: 0; right: 0; bottom: 0}; margin: {left: 0; top: 0; right: 0; bottom: 0}}
	This.container:={cornerRadius: 5; maxHeight: 0; maxWidth: 0; backgroundColor: "yellow"; backgroundOpacity: 50; \
		borderColor: "gray"; borderOpacity: 100; borderSize: 1; autoPosition: False; \
		padding: {left: 10; top: 10; right: 10; bottom: 10}; shadowOn: False; shadowOffset: 2}
	This.arrow:={width: 20; height: 10; position: "middle"; offset: 10; curved: False; cornerCurveStart: 0.5; cornerCurveEnd: 0.15; arrowCurve: 0.9}
	This.closeBox:={display: False; size: 5}
	This.subForm:={name: ""; width: 0; height: 0}
	This.animation:={isActive: True; refresh: 20; \
		blink: {number: 0; duration: 1000; on: 50}; \
		jump: {number: 0; on: 50; duration: 1000; offset: 20}; \
		fade: {in: False; out: False; timer: {in: 500; out: 500}}}
	This.debug:={showSvgArea: False; showSVGViewer: False}
	This.footer:={actions: []; color: ""}
	This.icon:=Null
	
Function _merge($target : Object; $source : Object)
	// fusion profonde : les objets sont fusionnés, le reste est remplacé
	var $key : Text
	For each ($key; $source)
		If (($key#"failImport") && ($key#"templateName") && ($key#"templatePath") && ($key#"pu"))
			If ((Value type($source[$key])=Is object) && (Value type($target[$key])=Is object))
				This._merge($target[$key]; $source[$key])
			Else 
				$target[$key]:=$source[$key]
			End if 
		End if 
	End for each 
	
	// MARK: - API 1.8 (accesseurs : sans paramètre = lecture, avec paramètre = écriture et renvoie This)
	
Function checkRebuild()
	If (Bool(This._state.displayed) && Bool(This.global.autoRebuild))
		This.show()
	End if 
	
Function name($value : Text) : Variant
	If (Count parameters=0)
		return This.global.name
	End if 
	This.global.name:=$value
	return This
	
Function position($position : Text; $defaultArrow : Boolean) : Variant
	// "top" | "top-left" | ... | "right-bottom" ; $defaultArrow (vrai par défaut) aligne la flèche comme en 1.8
	var $p : Text
	If (Count parameters=0)
		return This.target.tipPosition
	End if 
	$p:=This.normalizePosition($position)
	If ($p="")
		return This
	End if 
	This.target.tipPosition:=$p
	If ((Count parameters<2) || $defaultArrow)
		Case of 
			: (($p="@-left") | ($p="@-top"))
				This.arrow.position:="start"
			: (($p="@-right") | ($p="@-bottom"))
				This.arrow.position:="end"
			Else 
				This.arrow.position:="center"
		End case 
	End if 
	return This._changed()
	
Function targetCoordinates($left : Integer; $top : Integer; $right : Integer; $bottom : Integer) : Variant
	If (Count parameters=0)
		return This.target.coordinate
	End if 
	This.target.coordinate:={left: $left; top: $top; right: $right; bottom: $bottom}
	return This._changed()
	
Function targetMargin($left : Integer; $top : Integer; $right : Integer; $bottom : Integer) : Variant
	If (Count parameters=0)
		return This.target.margin
	End if 
	If (Count parameters=1)
		This.target.margin:={left: $left; top: $left; right: $left; bottom: $left}
	Else 
		This.target.margin:={left: $left; top: $top; right: $right; bottom: $bottom}
	End if 
	return This._changed()
	
Function padding($value : Integer) : Variant
	If (Count parameters=0)
		return This.container.padding.top
	End if 
	This.container.padding:={left: $value; top: $value; right: $value; bottom: $value}
	return This._changed()
	
Function globalOpacity($value : Integer) : Variant
	If (Count parameters=0)
		return This.container.backgroundOpacity
	End if 
	This.text.opacity:=$value
	This.container.backgroundOpacity:=$value
	This.container.borderOpacity:=$value
	return This._changed()
	
Function tipDuration($value : Real) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.global.tipDuration
	End if 
	This.global.tipDuration:=$value
	return This._changed()
	
Function autoRebuild($value : Boolean) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.global.autoRebuild
	End if 
	This.global.autoRebuild:=$value
	return This._changed()
	
Function fontColor($value : Text) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.text.fontColor
	End if 
	This.text.fontColor:=$value
	return This._changed()
	
Function fontName($value : Text) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.text.fontName
	End if 
	This.text.fontName:=$value
	return This._changed()
	
Function fontSize($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.text.fontSize
	End if 
	This.text.fontSize:=$value
	return This._changed()
	
Function label($value : Text) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.text.value
	End if 
	This.text.value:=$value
	return This._changed()
	
Function textOpacity($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.text.opacity
	End if 
	This.text.opacity:=$value
	return This._changed()
	
Function textRotation($value : Text) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.text.rotation
	End if 
	This.text.rotation:=$value
	return This._changed()
	
Function targetName($value : Text) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.target.name
	End if 
	This.target.name:=$value
	return This._changed()
	
Function targetOffset($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.target.offset
	End if 
	This.target.offset:=$value
	return This._changed()
	
Function shadow($value : Boolean) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.shadowOn
	End if 
	This.container.shadowOn:=$value
	return This._changed()
	
Function backgroundColor($value : Text) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.backgroundColor
	End if 
	This.container.backgroundColor:=$value
	return This._changed()
	
Function bgColor($value : Text) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.backgroundColor
	End if 
	This.container.backgroundColor:=$value
	return This._changed()
	
Function backgroundOpacity($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.backgroundOpacity
	End if 
	This.container.backgroundOpacity:=$value
	return This._changed()
	
Function bgOpacity($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.backgroundOpacity
	End if 
	This.container.backgroundOpacity:=$value
	return This._changed()
	
Function borderColor($value : Text) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.borderColor
	End if 
	This.container.borderColor:=$value
	return This._changed()
	
Function borderOpacity($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.borderOpacity
	End if 
	This.container.borderOpacity:=$value
	return This._changed()
	
Function borderSize($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.borderSize
	End if 
	This.container.borderSize:=$value
	return This._changed()
	
Function cornerRadius($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.cornerRadius
	End if 
	This.container.cornerRadius:=$value
	return This._changed()
	
Function shadowOffset($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.shadowOffset
	End if 
	This.container.shadowOffset:=$value
	return This._changed()
	
Function maxHeight($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.maxHeight
	End if 
	This.container.maxHeight:=$value
	return This._changed()
	
Function maxWidth($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.container.maxWidth
	End if 
	This.container.maxWidth:=$value
	return This._changed()
	
Function arrowCurve($value : Real) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.arrow.arrowCurve
	End if 
	This.arrow.arrowCurve:=$value
	return This._changed()
	
Function arrowHeight($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.arrow.height
	End if 
	This.arrow.height:=$value
	return This._changed()
	
Function arrowOffset($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.arrow.offset
	End if 
	This.arrow.offset:=$value
	return This._changed()
	
Function arrowPosition($value : Text) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.arrow.position
	End if 
	This.arrow.position:=$value
	return This._changed()
	
Function arrowWidth($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.arrow.width
	End if 
	This.arrow.width:=$value
	return This._changed()
	
Function cornerCurveEnd($value : Real) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.arrow.cornerCurveEnd
	End if 
	This.arrow.cornerCurveEnd:=$value
	return This._changed()
	
Function cornerCurveStart($value : Real) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.arrow.cornerCurveStart
	End if 
	This.arrow.cornerCurveStart:=$value
	return This._changed()
	
Function curved($value : Boolean) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.arrow.curved
	End if 
	This.arrow.curved:=$value
	return This._changed()
	
Function closeBoxDisplay($value : Boolean) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.closeBox.display
	End if 
	This.closeBox.display:=$value
	return This._changed()
	
Function closeBoxSize($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.closeBox.size
	End if 
	This.closeBox.size:=$value
	return This._changed()
	
Function subformName($value : Text) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.subForm.name
	End if 
	This.subForm.name:=$value
	return This._changed()
	
Function animated($value : Boolean) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.isActive
	End if 
	This.animation.isActive:=$value
	return This._changed()
	
Function animationFrameRate($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.refresh
	End if 
	This.animation.refresh:=$value
	return This._changed()
	
Function blinkDuration($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.blink.duration
	End if 
	This.animation.blink.duration:=$value
	return This._changed()
	
Function blinkNumber($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.blink.number
	End if 
	This.animation.blink.number:=$value
	return This._changed()
	
Function blinkOn($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.blink.on
	End if 
	This.animation.blink.on:=$value
	return This._changed()
	
Function jumpDuration($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.jump.duration
	End if 
	This.animation.jump.duration:=$value
	return This._changed()
	
Function jumpNumber($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.jump.number
	End if 
	This.animation.jump.number:=$value
	return This._changed()
	
Function jumpOffset($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.jump.offset
	End if 
	This.animation.jump.offset:=$value
	return This._changed()
	
Function jumpOn($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.jump.on
	End if 
	This.animation.jump.on:=$value
	return This._changed()
	
Function fadeIn($value : Boolean) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.fade.in
	End if 
	This.animation.fade.in:=$value
	return This._changed()
	
Function fadeOut($value : Boolean) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.fade.out
	End if 
	This.animation.fade.out:=$value
	return This._changed()
	
Function timerFadeIn($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.fade.timer.in
	End if 
	This.animation.fade.timer.in:=$value
	return This._changed()
	
Function timerFadeOut($value : Integer) : Variant
	// 1.8 : getter sans paramètre, setter avec paramètre (renvoie maintenant This, chaînable)
	If (Count parameters=0)
		return This.animation.fade.timer.out
	End if 
	This.animation.fade.timer.out:=$value
	return This._changed()
	
