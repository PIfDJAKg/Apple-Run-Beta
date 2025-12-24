extends Node

var aes = AESContext.new()
var key = "aPpLERUN25superKEY67SHifRATOr-42"
#var iv = "SUPERpidjakMANGO"

# Called when the node enters the scene tree for the first time.
func encrypt(data: String):
	return Marshalls.utf8_to_base64(data)
	
func decrypt(data: String):
	return Marshalls.base64_to_utf8(data)
