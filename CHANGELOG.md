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

## 1.8.1

Correction de `failImport` dans `cs.Tip` (PR #4).

## 1.8.0

Migration 4D 21 R4 (voir ANALYSIS.md).
