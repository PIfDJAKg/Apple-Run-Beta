extends Control

@onready var http_request_news: HTTPRequest = $http_reques_news
@onready var http_request_image: HTTPRequest = $http_request_image
var link: String = ""

func _ready():
	#var url = "https://www.dropbox.com/scl/fi/9xntntybfvzoz2h00btre/version.txt?rlkey=2234k9g1crv7pjwwab8a59imn&st=pu6cjcly&dl=1"
	var url = "https://www.dropbox.com/scl/fi/s3y3kjcm940n6p604vi27/news-post.json?rlkey=wtsm0jhic7mu5w0k9mehr60g0&st=mcogr72l&dl=1"
	http_request_news.request(url)

func _on_http_request_request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray) -> void:
	if response_code == 200:
		var file_content = body.get_string_from_utf8()
		print("Файл получен:\n", file_content)
		
		var parse_result = JSON.parse_string(file_content)
		
		if parse_result["link"]:
			link = parse_result["link"]
			$link_btn.visible = true
			
		if parse_result["text"]:
			$Label.text = parse_result["text"]
			
		if parse_result["image"]:
			var error = http_request_image.request(parse_result["image"])
	else:
		print("Ошибка загрузки файла: ", response_code)

func _on_http_request_image_request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray) -> void:
	if response_code == 200:
		var image = Image.new()
		var error = image.load_png_from_buffer(body)
		if error == OK:
			print("OK image")
			var img_texture = ImageTexture.new()
			img_texture = ImageTexture.create_from_image(image)
			$banner.texture = img_texture
	else:
		print("Ошибка загрузки файла: ", response_code)


func _on_link_btn_pressed() -> void:
	if link != "":
		OS.shell_open(link)
