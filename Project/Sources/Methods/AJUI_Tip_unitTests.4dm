//%attributes = {"invisible":true}
// ----------------------------------------------------
// Réécriture 2.0 pour 4D 21 R4 : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE($quit : Boolean)
// Tests unitaires du composant, sans formulaire : rendu, positions, flèches, texte riche, modèles, API 1.8, animations,
// + rendus PNG (unit_renders/) et mesure (200 rendus). Résultat : AJUI_Tip_unit_result.json (dossier du projet).
// En ligne de commande : 4D --project ... --headless --dataless --startup-method AJUI_Tip_unitTests_quit
var $res; $o; $r; $f; $t2; $e : Object
var $tip; $tip2 : cs.Tip
var $leg : cs.TipLegacy
var $checks : Collection:=[]
var $out : 4D.Folder
var $pos; $name; $svg : Text
var $i; $ms; $n : Integer
var $pict : Picture
var $w; $h : Integer
var $ok : Boolean

$out:=Folder(fk database folder).folder("unit_renders")
$out.create()
$res:={startedAt: Timestamp; version: Application version(*)}

// --- rendu : 12 positions, classique
For each ($pos; ["top-left"; "top-center"; "top-right"; "bottom-left"; "bottom-center"; "bottom-right"; "left-top"; "left-middle"; "left-bottom"; "right-top"; "right-middle"; "right-bottom"])
	$tip:=cs.Tip.new("x"; "Bonjour AJUI_Tip\rdeuxième ligne").position($pos)
	$r:=cs.TipRenderer.new($tip).render(1)
	PICTURE PROPERTIES($r.picture; $w; $h)
	$checks.push({name: "render "+$pos; ok: ($w=$r.width) && ($h=$r.height) && ($w>40) && ($h>20); detail: {w: $w; h: $h; side: $r.side; arrow: cs.TipRenderer.new($tip).side}})
	WRITE PICTURE FILE($out.file("pos_"+$pos+".png").platformPath; $r.picture; ".png")
End for each 

// --- thèmes
For each ($name; cs.TipThemes.me.names())
	$tip:=cs.Tip.new("x"; "Thème « "+$name+" »\rDeuxième ligne").theme($name).position("bottom-left")
	$tip.withTitle("Titre "+$name)
	WRITE PICTURE FILE($out.file("theme_"+$name+".png").platformPath; $tip.render(); ".png")
End for each 

// --- options riches
$tip:=cs.Tip.new({target: "x"; theme: "light"; title: "Contenu riche"; text: "Texte <b>gras</b>, <i>italique</i>, <span style=\"color:#D64545\">rouge</span><br>et une deuxième ligne avec &amp; esperluette."; position: "right"; closeBox: True; maxWidth: 220})
WRITE PICTURE FILE($out.file("rich.png").platformPath; $tip.render(); ".png")
$checks.push({name: "rich markup kept as tspan"; ok: (Position("<tspan font-weight"; $tip.svg())>0) && (Position("<tbreak/>"; $tip.svg())>0)})
$tip:=cs.Tip.new("x"; "Texte avec < et > et & bruts").theme("dark")
$checks.push({name: "plain text escaped"; ok: (Position("&lt;"; $tip.svg())>0) && (Position("&amp;"; $tip.svg())>0)})
$tip:=cs.Tip.new("x"; "<b>non fermé")
$svg:=$tip.svg()
$checks.push({name: "invalid markup falls back to escaped text"; ok: (Position("&lt;b&gt;"; $svg)>0); detail: Substring($svg; Position("<textArea"; $svg); 160)})
$tip:=cs.Tip.new("x"; "Une longue phrase qui doit passer à la ligne automatiquement grâce à maxWidth.").theme("info")
$tip.maxWidth(150)
$r:=cs.TipRenderer.new($tip).render(1)
$checks.push({name: "maxWidth wraps"; ok: ($r.content.width<=152) && ($r.content.height>20); detail: $r.content})
WRITE PICTURE FILE($out.file("maxwidth.png").platformPath; $r.picture; ".png")
$tip:=cs.Tip.new("x"; "Flèche courbée").theme("modern").position("top-center")
WRITE PICTURE FILE($out.file("curved_top.png").platformPath; $tip.render(); ".png")
$tip.position("left")
WRITE PICTURE FILE($out.file("curved_left.png").platformPath; $tip.render(); ".png")
$tip:=cs.Tip.new("x"; "Rotation à gauche").theme("warning")
$tip.textRotation("left")
WRITE PICTURE FILE($out.file("rotation_left.png").platformPath; $tip.render(); ".png")
$tip:=cs.Tip.new("x"; "Visite guidée : pied avec actions").theme("modern").withTitle("Étape 2")
$tip.withActions([{id: "previous"; label: "‹ Précédent"; align: "left"}; {id: "next"; label: "Suivant ›"; align: "right"; primary: True}])
$tip.closeBoxDisplay(True)
WRITE PICTURE FILE($out.file("tour_footer.png").platformPath; $tip.render(); ".png")
$checks.push({name: "footer actions ids"; ok: (Position("id=\"action_next\""; $tip.svg())>0) && (Position("id=\"closebox\""; $tip.svg())>0)})
$tip:=cs.Tip.new("x"; "Avec ombre").theme("light")
$tip.shadow(True).shadowOffset(4)
WRITE PICTURE FILE($out.file("shadow.png").platformPath; $tip.render(); ".png")

// --- géométrie placeRect (règles 1.8)
$tip:=cs.Tip.new()
$t2:={left: 100; top: 100; right: 200; bottom: 120}
$r:=$tip.placeRect(80; 40; $t2; "top-center")
$checks.push({name: "placeRect top-center"; ok: ($r.left=110) && ($r.top=60) && ($r.right=190) && ($r.bottom=100); detail: $r})
$r:=$tip.placeRect(80; 40; $t2; "right-middle")
$checks.push({name: "placeRect right-middle"; ok: ($r.left=200) && ($r.top=90); detail: $r})
$tip.targetMargin(5)
$tip.targetOffset(3)
$r:=$tip.placeRect(80; 40; $t2; "bottom-left")
$checks.push({name: "placeRect bottom-left margin+offset"; ok: ($r.left=103) && ($r.top=125); detail: $r})
$checks.push({name: "autoCandidates"; ok: ($tip.autoCandidates("bottom-center").join(",")="bottom-left,bottom-right,top-center,top-left,top-right") && ($tip.autoCandidates("left-top").join(",")="left-middle,left-bottom,right-middle,right-top,right-bottom") && ($tip.arrowFor("bottom-right")="end"); detail: $tip.autoCandidates("bottom-center")})
$checks.push({name: "fits / flip"; ok: Not($tip.fits({left: -5; top: 0; right: 10; bottom: 10}; {left: 0; top: 0; right: 100; bottom: 100})) && ($tip.flipPosition("top-left")="bottom-left") && ($tip.flipPosition("right-middle")="left-middle")})

// --- accesseurs 1.8 (getter/setter) et chaînage
$tip:=cs.Tip.new()
$ok:=($tip.label("abc")=$tip) && ($tip.label()="abc")
$ok:=$ok && ($tip.fontSize()=11) && ($tip.backgroundColor()="yellow")
$tip.position("top")
$ok:=$ok && ($tip.position()="top-center") && ($tip.arrowPosition()="center")
$tip.position("left-top"; False)
$ok:=$ok && ($tip.position()="left-top") && ($tip.arrowPosition()="center")
$tip.globalOpacity(80)
$ok:=$ok && ($tip.textOpacity()=80) && ($tip.borderOpacity()=80)
$checks.push({name: "1.8 accessors"; ok: $ok})

// --- configuration à plat / structure 1.8
$tip:=cs.Tip.new({target: "btn"; text: "Salut"; position: "bottom"; theme: "dark"; duration: 3000; closeBox: True; style: {radius: 12}})
$checks.push({name: "flat config"; ok: ($tip.target.name="btn") && ($tip.text.value="Salut") && ($tip.target.tipPosition="bottom-center") && ($tip.container.backgroundColor="#2B2F36") && ($tip.global.tipDuration=3000) && $tip.closeBox.display && ($tip.container.cornerRadius=12)})
$tip:=cs.Tip.new({text: {value: "old"; fontSize: 14}; container: {backgroundColor: "red"}})
$checks.push({name: "1.8 structured config"; ok: ($tip.text.value="old") && ($tip.text.fontSize=14) && ($tip.container.backgroundColor="red") && ($tip.container.borderColor="gray")})
$checks.push({name: "auto names unique"; ok: (cs.Tip.new().global.name#cs.Tip.new().global.name)})

// --- modèles JSON (export / import, compat 1.8)
$tip:=cs.Tip.new("x"; "Modèle exporté").theme("success").position("bottom-right")
$tip.export("codesky_test"; Folder(fk database folder).folder("codesky_tpl").platformPath)
$tip2:=cs.Tip.new({templateName: "codesky_test"; templatePath: Folder(fk database folder).folder("codesky_tpl").platformPath})
$checks.push({name: "template roundtrip"; ok: Not($tip2.failImport) && ($tip2.text.value="Modèle exporté") && ($tip2.container.backgroundColor="#E7F6EC") && ($tip2.target.tipPosition="bottom-right")})
$tip2:=cs.Tip.new({templateName: "absent"; templatePath: Folder(fk database folder).folder("codesky_tpl").platformPath})
$checks.push({name: "template missing -> failImport"; ok: $tip2.failImport})
$checks.push({name: "loadTemplates"; ok: (AJUI_Tip_loadTemplates(Folder(fk database folder).folder("codesky_tpl").platformPath).length=1)})

// --- API 1.8 « New AJUI_Tip »
$leg:=New AJUI_Tip
$leg.TargetName("info")
$leg.TipName("tipInfo")
$leg.TipPosition("top")
$leg.TextLabel("Bonjour")
$leg.CornerRadius(9)
$checks.push({name: "New AJUI_Tip legacy API"; ok: ($leg.TextLabel()="Bonjour") && ($leg.TipPosition()="top-center") && ($leg.TipName()="tipInfo") && ($leg.target.name="info") && ($leg.container.cornerRadius=9) && ($leg.CornerRadius()=9)})
$checks.push({name: "AJUI_Tip returns cs.Tip"; ok: (AJUI_Tip=cs.Tip) && (OB Instance of(AJUI_Tip.new(); cs.Tip))})
$checks.push({name: "AJUI_Tip_info"; ok: (AJUI_Tip_info="AJUI_Tip (v21 R4) : 2.0.0")})

// --- animation : frame() pur
$tip:=cs.Tip.new("x"; "anim").position("top")
$tip.fade(True; True; 400; 400)
$tip._state.phase:="in"
$tip._state.startMs:=1000
$tip._state.showMs:=1000
$f:=$tip.frame(1200)
$ok:=(Round($f.opacity; 2)=0.5) && ($f.timer>0)
$f:=$tip.frame(1500)
$ok:=$ok && ($f.opacity=1) && ($tip._state.phase="shown")
$checks.push({name: "frame fade in"; ok: $ok; detail: $f})
$tip.duration(1000)
$f:=$tip.frame(2000)
$ok:=($f.timer=6) && ($f.request="")
$f:=$tip.frame(2500)  // 1000 + 400 (fade in) écoulés depuis show -> début du fondu sortant
$ok:=$ok && ($tip._state.phase="out")
$f:=$tip.frame(2700)
$ok:=$ok && (Round($f.opacity; 2)=0.5)
$f:=$tip.frame(3000)
$ok:=$ok && ($f.request="hide") && ($f.timer=0)
$checks.push({name: "frame duration + fade out"; ok: $ok; detail: $f})
$tip:=cs.Tip.new("x"; "blink")
$tip.blink(3; 1000)
$tip._state.phase:="shown"
$tip._state.showMs:=0
$tip._state.startMs:=0
$ok:=$tip.frame(100).visible && Not($tip.frame(700).visible) && $tip.frame(1200).visible && $tip.frame(3500).visible && ($tip.frame(3500).timer=0)
$checks.push({name: "frame blink"; ok: $ok})
$tip:=cs.Tip.new("x"; "jump").position("top")
$tip.jump(2; 20; 1000)
$tip._state.phase:="shown"
$tip._state.showMs:=0
$tip._state.pictOffset:={x: 0; y: 20}
$ok:=($tip.frame(500).dy=0) && ($tip.frame(0).dy=20) && ($tip.frame(2500).dy=20)
$checks.push({name: "frame jump"; ok: $ok})

// --- mesure : 200 rendus
$tip:=cs.Tip.new("x"; "Bonjour AJUI_Tip\rdeuxième ligne").position("bottom-center")
$ms:=Milliseconds
For ($i; 1; 200)
	$r:=cs.TipRenderer.new($tip).render(1)
End for 
$res.bench:={renders: 200; ms: Milliseconds-$ms}
$tip.shadow(True).closeBoxDisplay(True).curved(True)
$ms:=Milliseconds
For ($i; 1; 200)
	$r:=cs.TipRenderer.new($tip).render(1)
End for 
$res.benchFull:={renders: 200; ms: Milliseconds-$ms}
$ms:=Milliseconds
For ($i; 1; 200)
	$r:=$tip._render(False)
End for 
$res.benchCached:={renders: 200; ms: Milliseconds-$ms}

$res.checks:=$checks
$res.failed:=$checks.query("ok = false").length
$res.passed:=$checks.query("ok = true").length
$res.sampleSvg:=cs.Tip.new("x"; "Bonjour").position("bottom").svg()
Folder(fk database folder).file("AJUI_Tip_unit_result.json").setText(JSON Stringify($res; *))
If ($quit)
	QUIT 4D
End if 
