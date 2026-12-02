# Red flag ou green flag ?

Quiz de couple en un seul fichier (`index.html`) : 12 situations, un résultat
détaillé pour le joueur, et un espace admin protégé par mot de passe.

## Tester en local

```powershell
python -m http.server 8000
```

Puis ouvrir <http://localhost:8000/> (admin : <http://localhost:8000/#admin>).

## Héberger en ligne

Le site est 100 % statique : aucun build, aucune dépendance à installer.
Il suffit de publier le dossier tel quel.

### Netlify Drop (le plus simple)

1. Ouvrir <https://app.netlify.com/drop>
2. Glisser le dossier contenant `index.html`
3. Le site est en ligne avec une URL `https://…netlify.app` et le HTTPS
4. Créer un compte gratuit pour conserver le site et pouvoir le mettre à jour

### GitHub Pages

1. Créer un dépôt public sur <https://github.com/new>
2. Envoyer `index.html` (et ce README) dans le dépôt
3. `Settings` → `Pages` → Source : branche `main`, dossier `/ (root)`
4. Le site est publié sur `https://<utilisateur>.github.io/<depot>/`

### Cloudflare Pages

1. Ouvrir <https://pages.cloudflare.com/>
2. Créer un projet « Direct Upload » et glisser le dossier
3. URL `https://<projet>.pages.dev`

## Résultats en direct (optionnel, gratuit)

Par défaut, les résultats sont envoyés via un code à coller.
Pour une **liste des joueurs en direct sans aucune connexion** (admin direct sur
`/#admin`), suivre [`SUPABASE.md`](SUPABASE.md) : projet Supabase, exécution de
`supabase.sql`, puis renseignement de `SUPA_URL` et `SUPA_KEY` dans `index.html`.

> ⚠️ En mode direct, toute personne qui connaît `/#admin` peut voir et supprimer
> les résultats. Ne pas y stocker de données sensibles.
