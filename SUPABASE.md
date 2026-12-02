# Activer l'admin Supabase et les résultats en direct (gratuit)

Objectif : le **compte admin est dans Supabase**, la connexion sur le site donne
**directement** accès à la liste des joueurs (pas de clé séparée).
Le quiz continue de fonctionner sans ça (code à coller).

## 1. Créer le projet Supabase (3 min)

1. https://supabase.com/dashboard → **Sign in** (GitHub ou email, gratuit, sans carte)
2. **New project** : nom `redflag-quiz`, mot de passe de base de données au choix,
   région `Europe (Frankfurt)` ou `Paris`
3. Attendre ~2 minutes que le projet soit prêt

## 2. Créer les tables

1. Dans le projet : **SQL Editor** → **New query**
2. Ouvre https://github.com/Mayssaknis/redflag-quiz/blob/main/supabase.sql
   → bouton **Raw** → copie **tout**
3. Colle dans l'éditeur SQL
4. ⚠️ Remplace `TON-EMAIL-ADMIN@EXEMPLE.COM` par **l'email exact** que tu utiliseras
   pour le compte admin (deux fois dans le script)
5. Clique **Run** → message « Success »

## 3. Créer le compte admin dans Supabase

1. Menu **Authentication** → **Users** → **Add user** → **Create new user**
2. Renseigne :
   - **Email** : celui mis dans le SQL
   - **Password** : ton mot de passe admin
   - ✅ **Auto Confirm User** (important, sinon la connexion échoue)
3. Clique **Create user**

C'est ce couple email + mot de passe qui servira à te connecter sur le site.

### Empêcher les inscriptions publiques (recommandé)

**Authentication** → **Sign In / Up** → désactive
**« Allow new users to sign up »**.
Ainsi, personne ne peut créer un compte et voir les résultats.

## 4. Récupérer les 2 valeurs du site

**Project Settings** (roue crantée) → **API** :

- **Project URL** → `https://xxxxx.supabase.co`
- **anon public** (dans *Project API keys*) → la longue clé `eyJ...`

La clé `anon` est **publique**, c'est normal qu'elle soit dans le site.
Ne jamais utiliser la clé `service_role`.

## 5. Configurer le site

Dans `index.html`, tout en haut du script :

```js
const SUPA_URL="https://xxxxx.supabase.co";
const SUPA_KEY="eyJhbGciOi...";
```

Puis commit + push. (Ou demande-moi de le faire.)

## 6. Se connecter

1. Ouvre le site → **Espace admin**
2. Saisis l'**email** et le **mot de passe** du compte créé à l'étape 3
3. Tu arrives directement sur la liste des joueurs

Dès qu'un joueur termine le quiz, il apparaît dans la liste
(rafraîchissement toutes les 15 s). La connexion est mémorisée sur ton appareil.

## Bon à savoir

- Le mot de passe admin n'est **jamais** stocké dans le site : Supabase le vérifie.
- La session se renouvelle automatiquement.
- L'offre gratuite Supabase met le projet en pause après une longue inactivité ;
  il suffit de le réactiver depuis le tableau de bord.
