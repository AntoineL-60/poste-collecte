# Installation du Raspberry Pi

## Préparation de la carte SD

- Installer Raspberry Pi Imager sur l'ordinateur.
- Insérer la carte SD.
- Sélectionner Raspberry Pi OS.
- Configurer le nom de la machine, l'utilisateur et le réseau.
- Activer le SSH.
- Écrire le système sur la carte SD.

## Démarrage du Raspberry Pi

Insérer la carte SD dans le Raspberry Pi, le connecter au réseau puis le démarrer.

## Connexion SSH

Depuis l'ordinateur, utiliser la commande :

ssh utilisateur@adresse_ip

Pour éviter de devoir rentrer le mot de passe à chaque connexion, on utilise une clé SSH.

## Installation de Git

sudo apt update

sudo apt install git

## Récupération du projet

Configurer une clé SSH sur le Raspberry Pi et ajouter sa clé publique sur GitHub.

Cloner ensuite le dépôt :

git clone git@github.com:AntoineL-60/poste-collecte.git

Se déplacer dans le dossier :

cd poste-collecte

## Exécution du script

Pour lancer le script :

bash scripts/etat_systeme.sh /tmp

Un rapport est ensuite créer dans le dossier /tmp avec les informations système et réseau de la machine.
