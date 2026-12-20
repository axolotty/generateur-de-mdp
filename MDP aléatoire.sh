#!/bin/bash
# Générateur de mot de passe local : tirage dans /dev/urandom, aucun accès réseau.
export LC_ALL=C
oui() { local r; read -r -p "$1" r; [[ $r == [oOyY]* ]]; }

classes=()
oui "Inclure des chiffres ? " && classes+=('0123456789')
oui "Inclure des lettres minuscules ? " && classes+=('abcdefghijklmnopqrstuvwxyz')
oui "Inclure des lettres majuscules ? " && classes+=('ABCDEFGHIJKLMNOPQRSTUVWXYZ')
oui "Inclure des caractères spéciaux ? " && classes+=('!#$%&()*+,./:;<=>?@_{}-')
if oui "Exclure les caractères similaires: 0 o O 1 l I ? "; then
    for i in "${!classes[@]}"; do classes[i]=${classes[i]//[0oO1lI]/}; done
fi
read -r -p "Combien de caractères pour le mot de passe ? " car

if (( ${#classes[@]} == 0 )); then echo "Choisis au moins un type de caractères." >&2; exit 1; fi
if ! [[ $car =~ ^[1-9][0-9]{0,2}$ ]] || (( car < ${#classes[@]} )); then
    echo "Longueur invalide : entre ${#classes[@]} et 999." >&2; exit 1
fi

# On retire jusqu'à ce que chaque type demandé soit présent.
jeu=$(printf '%s' "${classes[@]}")
while :; do
    mdp=$(tr -dc "$jeu" < /dev/urandom | head -c "$car")
    for c in "${classes[@]}"; do
        [[ -n $(printf '%s' "$mdp" | tr -dc "$c") ]] || continue 2
    done
    break
done

printf '\nMot de passe : %s\n\n' "$mdp"
[[ -t 0 && -t 1 ]] || exit 0
read -rsn1 -p "Copie-le, puis appuie sur une touche : l'écran sera effacé."
clear
