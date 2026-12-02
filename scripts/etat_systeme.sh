	# Vérifier que le dossier existe et que l'utilisateur peut écrire dedans
	set -e
	#Vérifier que le dossier existe et que l'utilisateur peut écrire dedans
if [  -d "$1" ] && [ -w "$1" ] ; then
	echo "C'est un dossier"
	#creer  une variable date qui serviera a creer le nom du fichier
	date_actuelle=$(date +"%Y%m%d_%H%M%S")
	rapport="$1/etat_${date_actuelle}.txt"
	#Créer le rapport et arrêter le script si la création échoue
	if ! touch "$rapport"; then
		echo "Erreur : impossible de créer le fichier $rapport"
		exit 1
	fi
	#Récupérer les informations d'identification de la machine
	echo "=== Identification ===" >> "$rapport"
	echo "Nom de la machine : $(hostname)" >> "$rapport"
	echo "Nom de l'utilisateur : $(whoami)" >> "$rapport"
	date >> "$rapport"
	echo "Architecture : $(uname -m)" >> "$rapport"
	#Récupérer les informations du système d'exploitation
	echo "=== Système ===" >> "$rapport"
	echo "Version du noyau : $(uname -r)" >> "$rapport"
	echo "Temps d'utilisation : $(uptime -p)" >> "$rapport"
	#Afficher l'espace disque et la mémoire disponible
	echo "=== Ressources === " >> "$rapport"
	echo "L'espace disque" >> "$rapport"
	df -h >> "$rapport"
	echo "la mémoire disponible" >> "$rapport"
	free -h >> "$rapport"
	#Récupérer la configuration réseau de la machine
	echo "=== Réseau ===" >> "$rapport"
	echo "Adresses ip" >> "$rapport"
	ip a >> "$rapport"
	echo "Passerelle" >> "$rapport"
	ip route >> "$rapport"
	echo "DNS" >> "$rapport"
	cat /etc/resolv.conf >> "$rapport"
	#Récupérer l'adresse IP de la première passerelle par défaut
	echo "=== Connectivité ===" >> "$rapport"
	passerelle=$(ip route | awk '/^default/ {print $3}')
	echo "Test passerelle" >> "$rapport"
	echo "$passerelle" >> "$rapport"
	#Vérifier qu'une passerelle est configurée avant de la tester
	if [ -z "$passerelle" ]; then
		echo  "Aucune passerelle détectée" >> "$rapport"
	else
			#Tester la passerelle sans afficher les résultats dans la consol 
			if ping -c 4 "$passerelle" > /dev/null 2>&1 ; then
				echo "Passerelle accessible" >> "$rapport"
			else
				echo "La passerelle ne répond pas au ping" >> "$rapport"
			fi
	fi
	#Tester la connectivité Internet avec une adresse IP externe
	echo "Test de connexion" >> "$rapport"
	if ping -c 4 "8.8.8.8" > /dev/null 2>&1 ; then
		echo "Internet accessible" >> "$rapport"
	else
		echo "Le serveur 8.8.8.8 ne répond pas au ping" >> "$rapport"
	fi
	echo "Test de résolution DNS" >> "$rapport"
	if getent hosts google.fr > /dev/null 2>&1 ; then
		echo "Resolution DNS fonctionnelle" >> "$rapport"
	else
		echo "Resolution DNS non-Fonctionnelle" >> "$rapport"
	fi
	echo "=== Processus ===" >> "$rapport"
	#Trier les processus par consomation de mémoire décroissante
	#conserver les cinq premiers processus ainsi que l'en-tête
	echo "Top 5 des processus consommant le plus de RAM" >> "$rapport"
	ps aux --sort=-%mem | head -n 6  >> "$rapport"
	#afficher le chemin du rapport et terminer avec un code de réussite
	echo "$rapport"
	exit 0
else
	#Retourner une erreur si le dossier est inexistant ou non accessible en ecriture
	echo "Erreur : dossier inexistant ou non accessible en écriture" >&2
	exit 1
fi
