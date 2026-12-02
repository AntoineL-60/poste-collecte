# Poste de collecte

## Présentation du projet

Le but de ce projet est de créer un script Bash qui permet de récupérer automatiquement les informations d'un Raspberry Pi.

Toutes les informations récupérer sont stockées dans un fichier texte avec la date et l'heure de création.

## Les informations récupérées

- Le nom de la machine et de l'utilisateur
- La version du noyau et l'architecture
- L'espace disque et la mémoire disponible
- Les adresses IP, la passerelle et le DNS
- Les différents tests de connexion
- Les 5 processus qui consomment le plus de RAM

## Organisation du projet

- scripts/etat_systeme.sh : contient mon script Bash.
- docs/installation.md : explique comment installer le Raspberry Pi.
- docs/reseau.md : explique la configuration du réseau.
- .gitignore : permet de ne pas envoyer certains fichiers sur GitHub.

## Installation

Il faut d'abord cloner le dépôt GitHub sur le Raspberry Pi puis se déplacer dans le dossier du projet.

## Utilisation du script

Pour lancer le script il faut utiliser cette commande :

 bash scripts/etat_systeme.sh /tmp

Le script vérifie si le dossier existe et si on a les droits pour écrire dedans.

Si tout fonctionne correctement, un rapport est créer dans le dossier demandé et son chemin s'affiche dans la console.

Exemple :

 /tmp/etat_20261202_140758.txt

Si le script fonctionne il retourne 0, sinon il retourne un code d'erreur.

## Les difficultés rencontrées

Pendant la création de mon script j'ai rencontré quelques problèmes, notamment avec le test de la passerelle qui ne répondait pas au ping alors que Internet fonctionnait.

J'ai aussi appris à gérer les erreurs et à rediriger les résultats des commandes pour ne pas avoir trop d'informations qui s'affiche dans la console.

J'ai effectué mes premiers tests sur Ubuntu avec WSL.

## Auteur

Antoine Lefranc - BTS CIEL
