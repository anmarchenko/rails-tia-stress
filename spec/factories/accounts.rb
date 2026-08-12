# frozen_string_literal: true

FactoryBot.define do
  factory :account do
    sequence(:name) { |index| "Account #{index}" }
  end
end
