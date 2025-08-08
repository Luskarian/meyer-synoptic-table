extends Node
class_name NodeDict

@onready var _dict_list : Array[Dictionary] = [_zufechten_dict, _ochs_dict, _pflug_dict, _tag_dict, _olber_dict, _zornhut_dict, _langort_dict, _wechsel_dict, _nebenhut_dict, _eisenport_dict, _schrankhut_dict, _hangenort_dict, _schluessel_dict]

var _zufechten_start : Array[String] = []
var _zufechten_end : Array[String] = ["[Huten]", "Ochs", "Pflug", "Tag", "Olber", "Zornhut", "Langort", "Wechsel", "Nebenhut", "Eisenport", "Schrankhut", "Hangenort", "Schluessel", "Einhorn",
										"[Hauen]", "Oberhau", "Zornhau", "Mittelhau", "Uberzwerchhau", "Unterhau", "Schielhau", "Krumphau", "Zwerchhau", "Kurtzhau", "Gluetzhau", "Prellhau/Einfach", "Prellhau/Doppel", "Blendhau", "Windhau", "Kronhau", "Kniechelhau", "Sturzhau", "Wechselhau", "Schneller/Zekhruhr",
										"[Treffer]", "Nachreisen", "Umbschlagen", "Schlaudern", "Duplieren", "Umbschnappen", "Winden",
										"[Nehmer]", "Auffangen/Gerade Versatzung", "Auffangen/Unterhengen", "Abweisen/Dempfhau", "Abweisen/Wehrstreich", "Abweisen/Mittelhau", "Abweisen/Unterhau", "Absetzen/Stich", "Absetzen/Schielhau", "Absetzen/Gluetzhau", "Absetzen/Kronhau", "Absetzen/Zwerchhau", "Verkehren", "Abschneiden", "Verschieben", "Hangen", "Ausreissen", "Sperren",
										"[Reitzer]", "Reitzer/Kurtzhau", "Rosen", "Ablaufen", "Fehlen/Ablaufen", "Verfliegen", "Wechseln", "Durchwechseln", "Umbwechseln", "Wincken", "Zirkel", "Zucken",
										"[Ringen]", "Schneiden", "Durchwinden", "Hendedrucken", "Verstillen", "Ubergreifen", "Einlauffen"
										]

var _zufechten_notes : String = ""
var _zufechten_cite : Array[String] = []
var _zufechten_dict : Dictionary = {"name" : "Zufechten", "start" : _zufechten_start, "end" : _zufechten_end, "notes" : _zufechten_notes, "cite" : _zufechten_cite}

var _ochs_start : Array[String] = ["Zufechten"]
var _ochs_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _ochs_notes : String = ""
var _ochs_cite : Array[String] = []
var _ochs_dict : Dictionary = {"name" : "Ochs", "start" : _ochs_start, "end" : _ochs_end, "notes" : _ochs_notes, "cite" : _ochs_cite}

var _pflug_start : Array[String] = ["Zufechten"]
var _pflug_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _pflug_notes : String = ""
var _pflug_cite : Array[String] = []
var _pflug_dict : Dictionary = {"name" : "Pflug", "start" : _pflug_start, "end" : _pflug_end, "notes" : _pflug_notes, "cite" : _pflug_cite}

var _tag_start : Array[String] = ["Zufechten"]
var _tag_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _tag_notes : String = ""
var _tag_cite : Array[String] = []
var _tag_dict : Dictionary = {"name" : "Tag", "start" : _tag_start, "end" : _tag_end, "notes" : _tag_notes, "cite" : _tag_cite}

var _olber_start : Array[String] = ["Zufechten"]
var _olber_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _olber_notes : String = ""
var _olber_cite : Array[String] = []
var _olber_dict : Dictionary = {"name" : "Olber", "start" : _olber_start, "end" : _olber_end, "notes" : _olber_notes, "cite" : _olber_cite}

var _zornhut_start : Array[String] = ["Zufechten"]
var _zornhut_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _zornhut_notes : String = ""
var _zornhut_cite : Array[String] = []
var _zornhut_dict : Dictionary = {"name" : "Zornhut", "start" : _zornhut_start, "end" : _zornhut_end, "notes" : _zornhut_notes, "cite" : _zornhut_cite}

var _langort_start : Array[String] = ["Zufechten"]
var _langort_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _langort_notes : String = ""
var _langort_cite : Array[String] = []
var _langort_dict : Dictionary = {"name" : "Langort", "start" : _langort_start, "end" : _langort_end, "notes" : _langort_notes, "cite" : _langort_cite}

var _wechsel_start : Array[String] = ["Zufechten"]
var _wechsel_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _wechsel_notes : String = ""
var _wechsel_cite : Array[String] = []
var _wechsel_dict : Dictionary = {"name" : "Wechsel", "start" : _wechsel_start, "end" : _wechsel_end, "notes" : _wechsel_notes, "cite" : _wechsel_cite}

var _nebenhut_start : Array[String] = ["Zufechten"]
var _nebenhut_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _nebenhut_notes : String = ""
var _nebenhut_cite : Array[String] = []
var _nebenhut_dict : Dictionary = {"name" : "Nebenhut", "start" : _nebenhut_start, "end" : _nebenhut_end, "notes" : _nebenhut_notes, "cite" : _nebenhut_cite}

var _eisenport_start : Array[String] = ["Zufechten"]
var _eisenport_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _eisenport_notes : String = ""
var _eisenport_cite : Array[String] = []
var _eisenport_dict : Dictionary = {"name" : "Eisenport", "start" : _eisenport_start, "end" : _eisenport_end, "notes" : _eisenport_notes, "cite" : _eisenport_cite}

var _schrankhut_start : Array[String] = ["Zufechten"]
var _schrankhut_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _schrankhut_notes : String = ""
var _schrankhut_cite : Array[String] = []
var _schrankhut_dict : Dictionary = {"name" : "Schrankhut", "start" : _schrankhut_start, "end" : _schrankhut_end, "notes" : _schrankhut_notes, "cite" : _schrankhut_cite}

var _hangenort_start : Array[String] = ["Zufechten"]
var _hangenort_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _hangenort_notes : String = ""
var _hangenort_cite : Array[String] = []
var _hangenort_dict : Dictionary = {"name" : "Hangenort", "start" : _hangenort_start, "end" : _hangenort_end, "notes" : _hangenort_notes, "cite" : _hangenort_cite}

var _schluessel_start : Array[String] = ["Zufechten"]
var _schluessel_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _schluessel_notes : String = ""
var _schluessel_cite : Array[String] = []
var _schluessel_dict : Dictionary = {"name" : "Schluessel", "start" : _schluessel_start, "end" : _schluessel_end, "notes" : _schluessel_notes, "cite" : _schluessel_cite}

var _einhorn_start : Array[String] = ["Zufechten"]
var _einhorn_end : Array[String] = ["[Treffer]", "[Nehmer]", "[Reitzer]", "[Ringen]"]
var _einhorn_notes : String = ""
var _einhorn_cite : Array[String] = []
var _einhorn_dict : Dictionary = {"name" : "Einhorn", "start" : _einhorn_start, "end" : _einhorn_end, "notes" : _einhorn_notes, "cite" : _einhorn_cite}

func _get_dict(node_type : String) -> Dictionary:
	for dict in _dict_list:
		if node_type == dict["name"]:
			return dict
	
	return _zufechten_dict
