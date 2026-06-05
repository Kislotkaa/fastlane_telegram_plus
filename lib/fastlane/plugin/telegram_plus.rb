require 'fastlane/plugin/telegram_plus/version'

module Fastlane
  module TelegramPlus
    # Return all .rb files inside the "actions" and "helper" directory
    def self.all_classes
      pattern = 'telegram_plus/**/{actions,helper}/*.rb'
      Dir[File.expand_path(pattern, File.dirname(__FILE__))]
    end
  end
end

# By default we want to import all available actions and helpers
# A plugin can contain any number of actions and plugins
Fastlane::TelegramPlus.all_classes.each do |current|
  require current
end
