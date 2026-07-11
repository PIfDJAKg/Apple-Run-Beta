extends Node


func _ready():
	DiscordRPC.app_id = 1525359576780767293
	DiscordRPC.details = "Apple RUN by Ndeshka"
	DiscordRPC.state = "In the Main Menu"
	DiscordRPC.large_image = "banner"
	DiscordRPC.large_image_text = "Try it now!"
	DiscordRPC.small_image = "icon"
	DiscordRPC.small_image_text = "Try in now!"

	DiscordRPC.start_timestamp = int(Time.get_unix_time_from_system())
	DiscordRPC.refresh()

func set_main_menu_state() -> void:
	DiscordRPC.state = "In the Main Menu"
	DiscordRPC.refresh()

func set_plains_state() -> void:
	DiscordRPC.state = "In the new race"
	DiscordRPC.refresh()
