require './config/boot'
require './config/environment'
require 'clockwork'

module Clockwork
  every(5.seconds, 'send_webpush') do
    puts "==> Gửi Web Push định kỳ..."
  end
end
