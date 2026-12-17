//%attributes = {"invisible":true}
// ----------------------------------------------------
// AJUI_Tip 2.0 pour 4D 21 R4 (projet d'exemples) : Grok Bot (Codesky), sous la supervision de Maurice Inzirillo — 17.12.2026
// Licence : MIT (voir le fichier « license » à la racine du dépôt)
// ----------------------------------------------------
#DECLARE() : Object
// scripts du test automatique de chaque exemple (ce qu'un utilisateur ferait à la souris)
var $s : Object
$s:={}
$s.Ex01_Minimal:=[\
	{name: "show"; do: Formula(Form.tip.show()); check: Formula(Form.tip.isVisible & OBJECT Get visible(*; Form.tip.objectName))}; \
	{name: "toggle cache"; do: Formula(Form.tip.toggle()); check: Formula(Not(Form.tip.isVisible))}]
$s.Ex02_Styles:=[\
	{name: "thème dark"; do: Formula(Form.tips.dark.show()); check: Formula(Form.tips.dark.isVisible & (Form.tips.dark.container.backgroundColor="#2B2F36"))}; \
	{name: "style perso"; do: Formula(Form.tips.custom.show()); check: Formula(Form.tips.custom.isVisible & (Form.tips.custom.text.fontName="Georgia"))}]
$s.Ex03_Positions:=[\
	{name: "top-left"; do: Formula(Form.tip.configure({position: "top-left"; text: "top-left"}).show()); check: Formula(Form.tip._state.rect.bottom<=180)}; \
	{name: "left-middle"; do: Formula(Form.tip.configure({position: "left-middle"; text: "left-middle"}).show()); check: Formula(Form.tip._state.rect.right<=330)}; \
	{name: "autoPosition repli"; do: Formula(Form.edge.autoPosition(True).position("left").show()); check: Formula((Form.edge._state.rect.left>=0) & (Form.edge.target.tipPosition#"left-middle"))}; \
	{name: "sans autoPosition, position gardée"; do: Formula(Form.edge.hide().autoPosition(False).position("left").show()); check: Formula(Form.edge.target.tipPosition="left-middle")}]
$s.Ex04_RichContent:=[\
	{name: "texte riche"; do: Formula(Form.rich.show()); check: Formula(Form.rich.isVisible & (Position("<tspan"; Form.rich.svg())>0))}; \
	{name: "icône + maxWidth"; do: Formula(Form.icon.show()); check: Formula(Form.icon.isVisible & (Position("<image"; Form.icon.svg())>0) & (Form.icon._state.render.width<=300))}; \
	{name: "actions affichées"; do: Formula(Form.act.show()); check: Formula(Position("action_ok"; Form.act.svg())>0)}; \
	{name: "clic action ok -> on(action)"; do: Formula(EXECUTE METHOD IN SUBFORM(Form.act.objectName; Formula($1._onClick("action_ok")); *; Form.act)); wait: 1; check: Formula((Form.status=Demo_tr("ex04_action"; "ok")) & Not(Form.act.isVisible))}]
$s.Ex05_Animations:=[\
	{name: "fondu"; do: Formula(Form.fade.show()); wait: 1; check: Formula(Form.fade._state.frames>1)}; \
	{name: "clignote"; do: Formula(Form.blink.show()); wait: 2; check: Formula(Form.blink._state.frames>2)}; \
	{name: "saute"; do: Formula(Form.jump.show()); wait: 2; check: Formula(Form.jump._state.frames>2)}; \
	{name: "showFor 500 ms"; do: Formula(Form.for.showFor(500)); wait: 3; check: Formula(Not(Form.for.isVisible))}]
$s.Ex06_ListboxORDA:=[\
	{name: "8 produits ORDA"; do: Formula(Form.row:=0); check: Formula(Form.products.length=8)}; \
	{name: "survol ligne 2"; do: Formula(Ex06_hover(2)); check: Formula(Form.tip.isVisible & (Position(Form.products[1].displayName; Form.tip.text.value)>0) & (Form.tip._state.rect.top>70))}; \
	{name: "survol ligne 4 (même bulle)"; do: Formula(Ex06_hover(4)); check: Formula(Form.tip.isVisible & (Position(Form.products[3].displayName; Form.tip.text.value)>0))}; \
	{name: "stock faible (ProductSelection.lowStock)"; do: Formula(Form.products:=ds.Product.all().lowStock()); check: Formula(Form.products.length=4)}; \
	{name: "survol hors ligne (en-tête, ligne 0)"; do: Formula(Ex06_hover(0)); check: Formula((Form.row=0) & Not(Form.tip.isVisible))}]
$s.Ex07_Validation:=[\
	{name: "3 erreurs"; do: Formula(Ex07_check_set("x"; "200"; "0123")); check: Formula(Form.errors.find("email").isVisible & Form.errors.find("age").isVisible & Form.errors.find("zip").isVisible)}; \
	{name: "email corrigé -> bulle cachée"; do: Formula(Ex07_check_set("nom@domaine.ch"; "200"; "0123")); check: Formula(Not(Form.errors.find("email").isVisible) & Form.errors.find("age").isVisible)}; \
	{name: "tout valide"; do: Formula(Ex07_check_set("nom@domaine.ch"; "42"; "1700")); check: Formula(Form.status=Demo_tr("ex07_valid"))}]
$s.Ex08_Tour:=[\
	{name: "start"; do: Formula(Form.tour.start()); check: Formula((Form.tour.index=0) & Form.tour.tip.isVisible)}; \
	{name: "suivant (clic dans la bulle)"; do: Formula(EXECUTE METHOD IN SUBFORM(Form.tour.tip.objectName; Formula($1._onClick("action_next")); *; Form.tour.tip)); wait: 1; check: Formula((Form.tour.index=1) & (Form.tour.tip.target.name="btnNew"))}; \
	{name: "étape 4"; do: Formula(Form.tour.goTo(3)); check: Formula(Form.tour.tip.target.name="list")}; \
	{name: "terminer"; do: Formula(EXECUTE METHOD IN SUBFORM(Form.tour.tip.objectName; Formula($1._onClick("action_done")); *; Form.tour.tip)); wait: 1; check: Formula((Form.status=Demo_tr("ex08_end")) & Not(Form.tour.isRunning))}]
$s.Ex09_HelpMode:=[\
	{name: "aide affichée"; do: Formula(Form.help.toggle()); wait: 1; check: Formula(Form.help.visible & Form.help.tips[0].isVisible & Form.help.tips[3].isVisible)}; \
	{name: "aide cachée"; do: Formula(Form.help.toggle()); wait: 2; check: Formula(Not(Form.help.tips[0].isVisible))}]
$s.Ex10_Templates:=[\
	{name: "thème maison"; do: Formula(Ex10_addTheme()); check: Formula(cs.AJUI_Tip.TipThemes.me.names().indexOf("ajar")>=0)}; \
	{name: "bulle thème ajar"; do: Formula(Form.t1:=cs.AJUI_Tip.Tip.new({target: "useTheme"; text: "ajar"; theme: "ajar"}).show()); check: Formula(Form.t1.container.backgroundColor="#003B5C")}; \
	{name: "export JSON"; do: Formula(Ex10_export()); check: Formula(Folder(fk database folder).file("Templates/demo_modele.json").exists)}; \
	{name: "relecture du modèle"; do: Formula(Form.t2:=cs.AJUI_Tip.Tip.new({templateName: "demo_modele"; templatePath: Form.templateFolder})); check: Formula(Not(Form.t2.failImport) & (Form.t2.text.title=Demo_tr("ex10_tpl_title")))}]
$s.Ex11_Legacy:=[\
	{name: "API 1.8 Show"; do: Formula(Form.old.Show()); check: Formula(Form.old.tip.isVisible & (Form.old.BackgroundColor()="#FFE08A"))}; \
	{name: "API 2.0 show"; do: Formula(Form.new.show()); check: Formula(Form.new.isVisible)}]
return $s
