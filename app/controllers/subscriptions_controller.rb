class SubscriptionsController < ApplicationController
  def create
    subscription = Subscription.find_or_initialize_by(endpoint: params[:endpoint])
    subscription.update!(
      p256dh: params[:keys][:p256dh],
      auth: params[:keys][:auth]
    )
    render json: { message: 'Đăng ký subscription thành công' }, status: :ok
  end
end
