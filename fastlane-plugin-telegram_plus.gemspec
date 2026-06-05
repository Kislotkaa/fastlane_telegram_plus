# coding: utf-8

lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'fastlane/plugin/telegram_plus/version'

Gem::Specification.new do |spec|
  spec.name          = 'fastlane-plugin-telegram_plus'
  spec.version       = Fastlane::TelegramPlus::VERSION
  spec.author        = 'Maxim Feduishkin'
  spec.email         = 'maksihill@yandex.ru'

  spec.summary       = 'Posts Telegram messages from fastlane'
  spec.homepage      = 'https://github.com/Kislotkaa/fastlane_telegram_plus'
  spec.license       = 'MIT'

  spec.files         = Dir['lib/**/*'] + %w[README.md LICENSE]
  spec.test_files    = spec.files.grep(%r{^(test|spec|features)/})
  spec.require_paths = ['lib']

  # Don't add a dependency to fastlane or fastlane_re
  # since this would cause a circular dependency

  spec.add_dependency 'multipart-post', '~> 2.0'

  spec.add_development_dependency 'pry', '~> 0.10'
  spec.add_development_dependency 'bundler', '>= 1.12', '< 2.0'
  spec.add_development_dependency 'rspec', '~> 3.6'
  spec.add_development_dependency 'rake', '~> 12.0'
  spec.add_development_dependency 'rubocop', '~> 0.49.1'
  spec.add_development_dependency 'simplecov', '~> 0.15'
  spec.add_development_dependency 'fastlane', '~> 2.53', '>= 2.53.1'
end
