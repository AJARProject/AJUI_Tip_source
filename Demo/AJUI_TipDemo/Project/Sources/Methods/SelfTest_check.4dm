//%attributes = {"invisible":true}
#DECLARE($name : Text; $ok : Boolean; $detail : Variant)
// enregistre un contrôle du formulaire SelfTest
Form.checks.push({name: $name; ok: $ok; detail: $detail})
