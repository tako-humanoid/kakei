extends Node2D

@onready var http_request = $HTTPRequest

func send_data(amount,merchant,category,payment_method):
	if http_request.get_http_client_status() != HTTPClient.STATUS_DISCONNECTED:
		print("まだ通信中です、前の処理が終わるまでまってね")
	
	var url = "https://script.google.com/macros/s/AKfycbwV-zoUOnQPCinJSLjzY3BlRmK4f-7QI_kNVBPUtdw-Z7uar84pqJOWKNlfNYj9y-dWZg/exec"
	var body = JSON.stringify({
		"amount": amount,
		"merchant": merchant,
		"category" : category,
		"payment_method" : payment_method
	})
	var headers = ["Content-Type: application/json"]
	var error = http_request.request(url,headers,HTTPClient.METHOD_POST,body)
	if error != OK:
		print("残念だけどリクエストは失敗だよ")
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	pass # Replace with function body.
func _on_http_request_request_completed(result, response_code, headers, body):
	print("応答コード: ", response_code) # ここが重要！
	print("レスポンス本体: ", body.get_string_from_utf8())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	send_data(1000,"JR","交通費","SUICA") # Replace with function body.
