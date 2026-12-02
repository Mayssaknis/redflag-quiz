# Activer les résultats en direct (Supabase, gratuit)

Le quiz fonctionne déjà sans ça (code à coller). Ce guide ajoute la **liste des
joueurs en temps réel** : dès qu'un joueur termine, il apparaît dans l'admin.

## 1. Créer le projet Supabase (2 min)

1. https://supabase.com/dashboard → **Sign in** (GitHub ou email, gratuit, sans carte)
2. **New project** : nom `redflag-quiz`, mot de passe de base de données au choix,
   région `Europe (Frankfurt)` ou `Paris`
3. Attendre ~2 minutes que le projet soit prêt

## 2. Créer les tables

1. Dans le projet : **SQL Editor** → **New query**
2. Copier tout le contenu de `supabase.sql`
3. **Remplacer** `CHANGE-MOI-CLE-LONGUE-ALEATOIRE` par une longue phrase secrète
   (30 caractères ou plus, par exemple `quiz-mayssa-2026-8f3k2m9x7p4q1z6v`)
   → c'est la clé que tu taperas dans l'admin
4. Cliquer **Run** (message « Success »)

## 3. Récupérer les deux valeurs

**Project Settings** (roue crantée) → **API** :

- **Project URL** → ressemble à `https://abcdefghij.supabase.co`
- **anon public** (dans *Project API keys*) → longue chaîne `eyJ...`

La clé `anon` est **publique**, c'est normal qu'elle soit dans le site.
Ne jamais utiliser la clé `service_role`.

## 4. Configurer le site

Dans `index.html`, tout en haut du script :

```js
const SUPA_URL="https://abcdefghij.supabase.co";
const SUPA_KEY="eyJhbGciOi...";
```

Puis commit + push (ou demande-moi de le faire).

## 5. Connecter l'admin

1. Ouvrir le site → **Espace admin** → ton mot de passe habituel
2. Dans **Clé des résultats en direct**, coller la phrase secrète choisie à l'étape 2
3. **Connecter** → « Connecté ✓ »

Les joueurs apparaissent ensuite tout seuls (rafraîchissement toutes les 15 s).

## Bon à savoir

- La clé des résultats est stockée dans le navigateur de l'admin, pas dans le code.
- Toute personne qui possède cette clé peut lire/supprimer les résultats :
  choisissez-la longue et ne la réutilisez pas ailleurs.
- Si tu la changes dans Supabase, reconnecte-la dans l'admin.
- L'offre gratuite Supabase met le projet en pause après une longue inactivité ;
  il suffit de le réactiver depuis le tableau de bord.
