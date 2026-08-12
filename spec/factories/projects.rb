# frozen_string_literal: true

FactoryBot.define do
  factory :project do
    association :account
    sequence(:name) { |index| "Project #{index}" }
  end
end
