require 'pusher'

pusher = Pusher::Client.new(
  app_id: '2128835',
  key: '84897771b30a6f8c45c8',
  secret: ENV.fetch("PUSHER_SECRET"),
  cluster: 'ap3',
  encrypted: true
)

pusher.trigger('my-channel', 'my-event', {
  message: 'hello world'
})
