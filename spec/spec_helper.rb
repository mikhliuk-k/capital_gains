ENV['APP_ENV'] = 'test'

require_relative '../boot'

RSpec.configure do |config|
  config.include Aruba::Api

  config.before :each, type: :aruba do
    setup_aruba
  end
end
