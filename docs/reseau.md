# Configuration réseau

## Adresse IP

L'adresse IP permet d'identifier une machine sur un réseau.

Pour connaitre les adresses IP de la machine :

ip a

## Masque de sous-réseau

Le masque permet de différencier la partie réseau et la partie machine d'une adresse IP.

## Passerelle

La passerelle permet de communiquer avec les autres réseaux, notamment Internet.

Pour afficher la passerelle :

ip route

## DNS

Le DNS permet de résoudre un nom de domaine en adresse IP.

Pour afficher la configuration DNS :

cat /etc/resolv.conf

## Tests de connectivité

Pour vérifier la connexion Internet :

ping -c 4 8.8.8.8

Pour vérifier la résolution DNS :

getent hosts google.fr

Ces différents tests sont effectuer automatiquement dans mon script Bash et les résultats sont enregistrés dans le rapport.
