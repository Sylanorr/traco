# Traço! — Plans as built

Application web 100 % front-end (aucun serveur) pour préparer des plans BACK : tracer des tronçons sur des PDF de plans, métrés, annotations, export PDF.

## Structure
- `index.html` : page + son de l'easter egg (MP3 en data-URI, id `easterAudio`)
- `application.js` : toute la logique (exportBack, saveProject, etc.)
- `style.css` : styles
- `vendor/pdf-lib.min.js` : bibliothèque d'export PDF (ne pas modifier)
- `vendor/pdf.runtime.js` + `vendor/pdf.worker.js` : lecteur PDF = pdf.js 4.10.38 (builds `pdf.mjs` / `pdf.worker.mjs` de pdfjs-dist, rechargés depuis jsDelivr le 2026-12-11 : les originaux n'avaient pas été récupérés)
- `examples/620785_TRE_+2_ED4.pdf` : plan test du bouton « Essayer avec un plan test »
- `boot-watch.js` : affiche une erreur si l'app ne démarre pas
- Images : `traco-logo.png`, `favicon.png`, `icon-*.png`

## Règles
- Pas de build : fichiers statiques, à tester en ouvrant `index.html` (ou via un petit serveur local).
- Encodage UTF-8 sans BOM. Interface en français (sélecteur de langue présent).
- Les paramètres `?v=NN` sur style.css / application.js servent à vider le cache : les incrémenter après chaque modification.
- Origine : récupéré le 2026-12-11 depuis un ancien site hébergé par ChatGPT (compte disparu). `../Traco-source` = copie brute d'origine, ne pas modifier.
