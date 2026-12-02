# Gestion des étudiants — Mini-projet React.js

Application React (Vite) de gestion des étudiants : connexion, tableau de bord, profil,
consultation, ajout d’un étudiant et statistiques.
EST Laâyoune · Bachelor « Développement Web, Mobile et Agents IA » · Prof. ELMOUKHTAR Noureddine.

## Lancer le projet

```bash
npm install
npm run dev
```

Ouvrir l’adresse affichée par Vite (en général http://localhost:5173).

**Identifiants de test :** `admin@est.ma` / `admin123`

## Lancer avec Docker

```bash
docker compose up -d --build   # http://localhost:8080
docker compose down            # arrêter
```

Le `Dockerfile` est multi-étapes : Node compile l’application, Nginx sert les fichiers du dossier `dist`
(port 80 du conteneur, publié sur le port 8080 de la machine).

## Intégration continue (GitHub Actions)

Le workflow `.github/workflows/ci.yml` s’exécute à chaque push sur `main` et à chaque pull request :
`npm ci`, `npm run lint`, `npm run build`, puis construction de l’image Docker.

## Notions utilisées

Composants fonctionnels, props, `useState`, `useContext` (AuthContext), `map()` avec `key`,
`filter()`, `reduce()`, formulaires contrôlés, rendu conditionnel.
Aucun backend : les données restent en mémoire (le rechargement de la page les réinitialise).

## Structure

```
src/
├── main.jsx                 // <AuthProvider><App /></AuthProvider>
├── App.jsx                  // useContext + état etudiants
├── context/AuthContext.jsx  // createContext + AuthProvider
├── components/              // Login, Dashboard, Accueil, Profil,
│                            // ListeEtudiants, FormulaireEtudiant, Statistiques
└── data/etudiants.js        // données initiales
```

## Organisation Git

- `main` : branche stable, qui ne reçoit que des fusions (`merge --no-ff`).
- Une branche par fonctionnalité : `feature/auth-context`, `feature/login`, `feature/dashboard`,
  `feature/profil`, `feature/consultation`, `feature/formulaire`, `feature/statistiques`, `docs/readme`.
- Chaque version fusionnée est marquée par un tag : `v0.1.0` … `v1.0.0`.

Voir l’historique : `git log --oneline --graph --all --decorate` et `git tag`.
