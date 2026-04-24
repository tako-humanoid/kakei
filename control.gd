extends Control

var type = ""
@onready var lineedit1 = $MarginContainer/VBoxContainer/Middle/MarginContainer/VBoxContainer/LineEdit
@onready var lineedit2 = $MarginContainer/VBoxContainer/Middle/MarginContainer/VBoxContainer/LineEdit2
@onready var lineedit3 = $MarginContainer/VBoxContainer/Middle/MarginContainer/VBoxContainer/LineEdit3
@onready var http_request = $HTTPRequest
@onready var grid = $MarginContainer/VBoxContainer/Middle/GridContainer
@onready var margin2 = $MarginContainer/VBoxContainer/Middle/MarginContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	type = "収入"
	move_to_input()


func _on_button_2_pressed() -> void:
	type = "資産移動"
	move_to_input()


func _on_button_3_pressed() -> void:
	type = "投資"
	move_to_input()


func _on_button_4_pressed() -> void:
	type = "消費"
	move_to_input()


func move_to_input():
	grid.visible = false
	margin2.visible = true
	
	

func _on_final_btn_pressed() -> void:
	if lineedit1.text != "" and lineedit2.text != "" and lineedit3.text != "":
		send_data(int(lineedit1.text),type,lineedit2.text,lineedit3.text)
		grid.visible = true
		margin2.visible = false
	
		pass # Replace with function body.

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
	
