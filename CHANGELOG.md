# Changelog

## 2.0.0 — 17.12.2026 (4D 21 R4)

Réécriture en classes.

- Classes publiées dans l'espace de noms `cs.AJUI_Tip` : `Tip`, `TipGroup`, `TipTour`, `TipThemes` (et internes `TipRenderer`, `TipFonts`, `TipRegistry`, `TipLegacy`).
- Configuration par objet (clés à plat), fonctions chaînables, thèmes, texte riche, icône, boutons d'action avec `on("action")`, `at()` pour viser un rectangle, `autoPosition`, visite guidée, groupes de bulles.
- Dessin SVG écrit directement (plus de dépendance 4D SVG), cache de rendu, animations dans le minuteur du sous-formulaire (plus de workers, `DELAY PROCESS` ni `Storage`).
- Compatibilité 1.8 : `New AJUI_Tip` (54 fonctions), fonctions 1.8 de `cs.Tip`, modèles JSON.
- Plus de création de méthode dans l'hôte (`CONFIRM` + `METHOD SET CODE` supprimés).
- Projet de démonstration `Demo/AJUI_TipDemo` : 11 exemples commentés et tests automatiques (`Demo_SelfTest`, `Demo_SmokeAll`).
- `.gitignore` renforcé.
- Démo : zone de code des exemples sur fond noir (Menlo) ; traduction de la démo et du composant en 5 langues (en, fr, de, it, es), anglais au démarrage et sélecteur de langue dans le lanceur.
- `Settings/directory.json` (fichier local) retiré du suivi git ; il reste dans l'historique.
- Documentation : sections « Principaux changements de la 2.0 » et « Prendre en main la démo » dans `README.md` (français et anglais) et `Demo/AJUI_TipDemo/README.md` mis à jour.

## 1.8.1

Correction de `failImport` dans `cs.Tip` (PR #4).

## 1.8.0

Migration 4D 21 R4 (voir ANALYSIS.md).
