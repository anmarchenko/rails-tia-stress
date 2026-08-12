# frozen_string_literal: true

class Project < ApplicationRecord
  belongs_to :account
  has_many :synthetic_records, dependent: :destroy

  validates :name, presence: true
end
