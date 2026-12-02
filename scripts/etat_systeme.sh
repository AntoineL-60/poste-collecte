#verifier que le dossier exist et pouvoir ecrire dedans
if [  -d "$1" ] && [ -w "$1" ] ; then
	echo "C'est un dossier"
	#creer  une variable date qui serviera a creer le nom du fichier
	date_actuelle=$(date +"%Y%m%d_%H%M%S")
	touch "$1/etat_${date_actuelle}.txt"
	echo "$1/etat_${date_actuelle}.txt"
	exit 0
else
	#retourner une erreur si le dossier n'existe pas
	echo "Erreur pas de dossier"
	exit 1
fi
