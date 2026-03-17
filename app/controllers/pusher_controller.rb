class PusherController < ApplicationController
  skip_forgery_protection only: :auth

  def auth
    if current_user
      # This authenticates every user. Don't do this in production!
      response = Pusher.authenticate(params[:channel_name], params[:socket_id])
      render json: response
    else
      render text: 'Forbidden', status: '403'
    end
  end
end
