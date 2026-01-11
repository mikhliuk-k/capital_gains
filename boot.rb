env = ENV.fetch('APP_ENV', 'development')

require 'bundler/setup'
Bundler.require(:default, env)

if env == 'test'
  require 'aruba/api'
  require 'aruba/rspec'
end

loader = Zeitwerk::Loader.new
loader.push_dir("#{__dir__}/lib")
loader.setup
