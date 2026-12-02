#!/bin/sh
# Remplace l'auteur de TOUS les commits (toutes les branches et tous les tags)
# par votre identité Git. Faire AVANT le premier "git push".
# Prérequis : git config user.name "Votre Nom" && git config user.email "vous@exemple.com"
NOM="$(git config user.name)"
EMAIL="$(git config user.email)"
[ -z "$NOM" ] || [ -z "$EMAIL" ] && { echo "Configurez d'abord user.name et user.email"; exit 1; }
export FILTER_BRANCH_SQUELCH_WARNING=1
git filter-branch -f --env-filter "
GIT_AUTHOR_NAME='$NOM'; GIT_AUTHOR_EMAIL='$EMAIL';
GIT_COMMITTER_NAME='$NOM'; GIT_COMMITTER_EMAIL='$EMAIL';
" --tag-name-filter cat -- --all
rm -rf .git/refs/original
echo "Terminé. Vérifiez avec : git log --format='%an <%ae> %s' | head"
