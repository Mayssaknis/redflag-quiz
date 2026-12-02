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

## Bon à savoir

Les résultats des joueurs sont stockés dans le navigateur et envoyés à l'admin
via un code à coller (ou WhatsApp). Pour une collecte **automatique** depuis
tous les appareils, il faudra ajouter un backend (Supabase, Firebase, etc.).
