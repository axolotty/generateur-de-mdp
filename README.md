# 🔐 generateur-de-mdp - Générateur de mot de passe Unix

![Bash](https://img.shields.io/badge/Bash-5%2B-informational?style=for-the-badge)
![Linux](https://img.shields.io/badge/Linux-Unix-orange?style=for-the-badge)
![Licence](https://img.shields.io/badge/Licence-GPLv3-green?style=for-the-badge)

Script Bash interactif de génération de mots de passe aléatoires. Le tirage est fait en local avec `/dev/urandom` : aucun mot de passe ne passe par le réseau.

---

## Fonctionnalités

- Génération locale, sans dépendance ni accès Internet
- Au moins un caractère de chaque type demandé
- Choix interactif des critères :
  - Chiffres
  - Lettres minuscules
  - Lettres majuscules
  - Caractères spéciaux
  - Exclusion des caractères similaires (`0`, `o`, `O`, `1`, `l`, `I`)
- Longueur du mot de passe au choix
- Affichage sécurisé : le mot de passe est effacé de l'écran après confirmation

---

## Prérequis

- Bash 5+

---

## Installation

```bash
git clone https://github.com/Axolotty/generateur-de-mdp.git
cd generateur-de-mdp
chmod +x "MDP aléatoire.sh"
```

---

## Utilisation

```bash
./"MDP aléatoire.sh"
```

Le script pose une série de questions :

```
Inclure des chiffres ? oui
Inclure des lettres minuscules ? oui
Inclure des lettres majuscules ? oui
Inclure des caractères spéciaux ? oui
Exclure les caractères similaires: 0 o O 1 l I ? non
Combien de caractères pour le mot de passe ? 16

Mot de passe : X7k$mP2@qRv!nL9w

Copie-le, puis appuie sur une touche : l'écran sera effacé.
```

---

## Fichiers du projet

| Fichier | Description |
|---------|-------------|
| `MDP aléatoire.sh` | Script principal de génération |

---

## Licence

[GPL-3.0](LICENSE)
