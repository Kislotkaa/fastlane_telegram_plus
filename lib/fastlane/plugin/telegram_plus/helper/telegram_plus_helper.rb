module Fastlane
  module Helper
    class TelegramPlusHelper
      # class methods that you define here become available in your action
      # as `Helper::TelegramPlusHelper.your_method`
      #
      def self.show_message
        UI.message('Hello from the telegram_plus plugin helper!')
      end
    end
  end
end
