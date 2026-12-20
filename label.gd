extends Label

func _ready():
	# Schriftart zuweisen (Pfad bei Bedarf anpassen)
	add_theme_font_override("font", load("res://pfad/zu/deiner_schrift.ttf"))
	
	# Countdown direkt beim Start berechnen
	update_countdown()

func update_countdown():
	# Aktuelles Datum abrufen
	var heute = Time.get_date_dict_from_system()
	var jahr = heute["year"]
	
	# Wenn der 24. Dezember dieses Jahr schon vorbei ist, nächstes Jahr nehmen
	if heute["month"] == 12 and heute["day"] > 24:
		jahr += 1
	
	# Ziel-Datum (24. Dezember) erstellen
	var weihnachten = {
		"year": jahr,
		"month": 12,
		"day": 24,
		"hour": 0,
		"minute": 0,
		"second": 0
	}
	
	# Heute um 00:00 Uhr als Basis für die Tagesberechnung
	var heute_mitternacht = {
		"year": heute["year"],
		"month": heute["month"],
		"day": heute["day"],
		"hour": 0,
		"minute": 0,
		"second": 0
	}
	
	# Differenz in Sekunden in Tage umrechnen (86400 Sekunden = 1 Tag)
	var unix_heute = Time.get_unix_time_from_datetime_dict(heute_mitternacht)
	var unix_weihnachten = Time.get_unix_time_from_datetime_dict(weihnachten)
	var tage = int((unix_weihnachten - unix_heute) / 86400)
	
	# Text im Label anpassen
	if tage == 0:
		add_theme_font_size_override("font_size", 80)
		position.y += 30
		text = "Heute ist Weihnachten!"
		$"../Label2".text = ""
	elif tage == 1:
		text = "Noch 1  Tag"
		$"../Label2".text = "bis Weihnachten!"
		position.x += 60
	else:
		text = "Noch " + str(tage) + " Tage"
		$"../Label2".text = "bis Weihnachten!"
