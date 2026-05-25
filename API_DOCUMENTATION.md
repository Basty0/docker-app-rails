# API Documentation - Authentification

Base URL : `http://localhost:3000/api/v1`

---

## 1. Inscription (Register)

**Endpoint** : `POST /api/v1/signup`

### Payload (Body JSON)

```json
{
  "user": {
    "email": "test@example.com",
    "password": "password123",
    "password_confirmation": "password123",
    "first_name": "Jean",
    "last_name": "Dupont",
    "phone_number": "0612345678"
  }
}
```

### Headers requis

| Header | Valeur |
|--------|--------|
| Content-Type | application/json |

### Réponse succès (200)

**Headers de réponse :**

```
Authorization: Bearer eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxIiwiZW1haWwiOiJ0ZXN0QGV4YW1wbGUuY29tIn0...
```

**Body :**

```json
{
  "status": {
    "code": 200,
    "message": "Inscription réussie."
  },
  "data": {
    "id": 1,
    "email": "test@example.com",
    "first_name": "Jean",
    "last_name": "Dupont",
    "phone_number": "0612345678",
    "created_at": "2026-05-25T12:00:00.000Z"
  }
}
```

### Réponse erreur (422)

```json
{
  "status": {
    "code": 422,
    "message": "Inscription échouée.",
    "errors": [
      "Email has already been taken",
      "Password confirmation doesn't match Password"
    ]
  }
}
```

---

## 2. Connexion (Login)

**Endpoint** : `POST /api/v1/login`

### Payload (Body JSON)

```json
{
  "user": {
    "email": "test@example.com",
    "password": "password123"
  }
}
```

### Headers requis

| Header | Valeur |
|--------|--------|
| Content-Type | application/json |

### Réponse succès (200)

**Headers de réponse :**

```
Authorization: Bearer eyJhbGciOiJIUzI1NiJ9...
```

**Body :**

```json
{
  "status": {
    "code": 200,
    "message": "Connexion réussie."
  },
  "data": {
    "id": 1,
    "email": "test@example.com",
    "first_name": "Jean",
    "last_name": "Dupont",
    "phone_number": "0612345678",
    "created_at": "2026-05-25T12:00:00.000Z"
  }
}
```

### Réponse erreur (401)

```json
{
  "error": "Invalid Email or password."
}
```

---

## 3. Profil utilisateur connecté

**Endpoint** : `GET /api/v1/me`

### Headers requis

| Header | Valeur |
|--------|--------|
| Authorization | Bearer \<token\> |

### Réponse succès (200)

```json
{
  "status": {
    "code": 200,
    "message": "Utilisateur connecté."
  },
  "data": {
    "id": 1,
    "email": "test@example.com",
    "first_name": "Jean",
    "last_name": "Dupont",
    "phone_number": "0612345678",
    "created_at": "2026-05-25T12:00:00.000Z"
  }
}
```

### Réponse erreur (401)

```json
{
  "error": "You need to sign in or sign up before continuing."
}
```

---

## 4. Déconnexion (Logout)

**Endpoint** : `DELETE /api/v1/logout`

### Headers requis

| Header | Valeur |
|--------|--------|
| Authorization | Bearer \<token\> |

### Réponse succès (200)

```json
{
  "status": {
    "code": 200,
    "message": "Déconnexion réussie."
  }
}
```

### Réponse erreur (401)

```json
{
  "status": {
    "code": 401,
    "message": "Session introuvable."
  }
}
```

---

## Utilisation du Token

1. Après un **signup** ou **login**, récupérez le token dans le **header `Authorization`** de la réponse.
2. Pour toutes les requêtes protégées, ajoutez ce header :

```
Authorization: Bearer eyJhbGciOiJIUzI1NiJ9...
```

3. Le token expire après **24 heures**.
4. Après un **logout**, le token est révoqué et ne peut plus être utilisé.

---

## Configuration Postman

### Variables d'environnement suggérées

| Variable | Valeur |
|----------|--------|
| base_url | http://localhost:3000/api/v1 |
| token | (copier après login) |

### Astuce : Sauvegarder le token automatiquement

Dans l'onglet **Tests** de la requête Login/Signup, ajoutez :

```javascript
var authHeader = pm.response.headers.get("Authorization");
if (authHeader) {
  pm.environment.set("token", authHeader.replace("Bearer ", ""));
}
```

Puis utilisez `{{token}}` dans le header Authorization des autres requêtes.
