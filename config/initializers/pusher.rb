require "pusher"

Pusher.app_id = "2128835"
Pusher.key = "84897771b30a6f8c45c8"
Pusher.secret = ENV.fetch("PUSHER_SECRET")
Pusher.cluster = "ap3"
Pusher.encrypted = true
