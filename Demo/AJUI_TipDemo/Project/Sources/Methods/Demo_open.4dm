//%attributes = {"invisible":true}
#DECLARE($form : Text)
// ouvre un exemple dans sa propre fenêtre
var $w : Integer
$w:=Open form window($form; Plain form window; Horizontally centered; Vertically centered)
DIALOG($form; {})
CLOSE WINDOW($w)
