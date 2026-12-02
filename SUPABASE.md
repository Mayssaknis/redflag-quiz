# Admin direct + résultats en direct (Supabase, gratuit)

Objectif : **aucune connexion**. La liste des joueurs s'affiche directement sur
`/#admin`. Le quiz continue de fonctionner sans Supabase (code à coller).

> ⚠️ **Mode non protégé** : toute personne qui connaît l'adresse `/#admin`
> peut voir et supprimer les résultats. C'est volontaire (pas d'authentification),
> mais ne mets pas de données sensibles dedans.

## 1. Créer le projet Supabase (3 min)

1. https://supabase.com/dashboard → **Sign in** (GitHub ou email, gratuit, sans carte)
2. **New project** : nom `redflag-quiz`, mot de passe de base de données au choix,
   région `Europe (Frankfurt)` ou `Paris`
3. Attendre ~2 minutes que le projet soit prêt

## 2. Créer les tables

1. Dans le projet : **SQL Editor** → **New query**
2. Ouvre https://github.com/Mayssaknis/redflag-quiz/blob/main/supabase.sql
   → bouton **Raw** → copie **tout**
3. Colle dans l'éditeur SQL → **Run** → message « Success »

Aucune modification à faire dans le script.

## 3. Récupérer les 2 valeurs du site

**Project Settings** (roue crantée) → **API** :

- **Project URL** → `https://xxxxx.supabase.co`
- **anon public** (dans *Project API keys*) → la longue clé `eyJ...`

La clé `anon` est **publique**, c'est normal qu'elle soit dans le site.
Ne jamais utiliser la clé `service_role`.

## 4. Configurer le site

Dans `index.html`, tout en haut du script :

```js
const SUPA_URL="https://xxxxx.supabase.co";
const SUPA_KEY="eyJhbGciOi...";
```

Puis commit + push. (Ou demande-moi de le faire.)

## 5. Utiliser

- Quiz : `https://mayssaknis.github.io/redflag-quiz/`
- Admin direct : `https://mayssaknis.github.io/redflag-quiz/#admin`

Dès qu'un joueur termine, il apparaît dans la liste (rafraîchissement 15 s).
Le lien « Espace admin » est masqué sur l'accueil pour éviter les curieux.

## Bon à savoir

- Aucun compte, aucun mot de passe : l'accès est **public**.
- L'offre gratuite Supabase met le projet en pause après une longue inactivité ;
  il suffit de le réactiver depuis le tableau de bord.
