extends RichTextLabel



var random_nicknames:Array[String] = [
	"some_dude",
	"john",
	"cheese",
	"aihoqwljlkqp",
	"MihcraftGuy",
	"tangerine_fan",
	"muhamed",
	"ahmed",
	"Justaguy",
	"toxic_fart",
	"FatBurp",
]
var random_messages_positive:Array[String] = [
	"W",
	"POGGIES!",
	"THATS MY STREAMER",
	":O",
	"touch some grass bro",
	"I can't belive he done this",
	"AAAAAAH",
	"dude is locked in",
	"HUH",
	"niceee",
	"CLIP THAT",
	"epic",
	"pro GAMER alert!!!",
]
var random_messages: Array[String] = [
	"bald",
	"this game is so peak",
	"Haha bald",
	"how do i take screenshot on ym pgone",
	"have you seen the new update??",
	"dawg what are you playing",
	"Just made some grilled cheese.",
	"i dont like this game",
	"Streamer",
	"pooping rn",
	"kinda windy today huh",
	"Why are you streaming THIS late??",
	"hop on fordknight",
	"can you unban me on your server pls",
	"you can use the jar skip over there",
]
var random_messages_negative:Array[String] = [
	"bro u suck at this",
	"L",
	"D:",
	"COOKED",
	"KEKW",
	"xd",
	"LMAO",
	"You are so bald",
	":sob:",
	"what a LOOSER",
	"skip",
	"can you do something else dude",
	"get a life",
	"streamer is STUPID",
]
var random_colors:Array[String] = [
	"red",
	"green",
	"yellow",
	"orange",
	"purple",
	"blue",
]

var chat:String = ""

@export var messages_type:int = 0


func _ready() -> void:
	$Timer.timeout.connect(new_msg)


func new_msg() -> void:
	$Timer.start(randf_range(0.3,0.9))
	var message:String = ""
	match messages_type:
		0:
			message = random_messages.pick_random()
		1:
			message = random_messages_positive.pick_random() 
		-1:
			message = random_messages_negative.pick_random()
	var st = "\n[color=%s]%s[/color]: %s"  % [random_colors.pick_random(),random_nicknames.pick_random()+ "_" + str(randi_range(100,5000)),message]
	chat += st
	if chat.count("\n") + 1 >= 17:
		var parts = chat.split("\n", true, 1)
		chat = parts[1] if parts.size() > 1 else ""
		#if chat.find("\n") != 0:
		#	chat.substr(chat.find("\n") + 1)
	text = str(chat)
	
