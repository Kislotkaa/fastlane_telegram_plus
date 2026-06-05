require 'spec_helper'
require 'net/http/post/multipart'

describe Fastlane::Actions::TelegramAction do
  describe '#run' do
    it 'sends message_thread_id when provided' do
      http = instance_double(Net::HTTP)
      request = instance_double(Net::HTTP::Post::Multipart)
      payload = nil

      allow(Net::HTTP).to receive(:new).and_return(http)
      allow(http).to receive(:use_ssl=)
      allow(http).to receive(:request).with(request).and_return('ok')
      allow(Net::HTTP::Post::Multipart).to receive(:new) do |_uri, params|
        payload = params
        request
      end

      Fastlane::Actions::TelegramAction.run(
        token: 'token',
        chat_id: '-100123',
        text: 'Hello',
        message_thread_id: 42
      )

      expect(payload['chat_id']).to eq('-100123')
      expect(payload['text']).to eq('Hello')
      expect(payload['message_thread_id']).to eq('42')
    end

    it 'does not send message_thread_id by default' do
      http = instance_double(Net::HTTP)
      request = instance_double(Net::HTTP::Post::Multipart)
      payload = nil

      allow(Net::HTTP).to receive(:new).and_return(http)
      allow(http).to receive(:use_ssl=)
      allow(http).to receive(:request).with(request).and_return('ok')
      allow(Net::HTTP::Post::Multipart).to receive(:new) do |_uri, params|
        payload = params
        request
      end

      Fastlane::Actions::TelegramAction.run(
        token: 'token',
        chat_id: '-100123',
        text: 'Hello'
      )

      expect(payload.key?('message_thread_id')).to eq(false)
    end
  end
end
