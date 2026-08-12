# frozen_string_literal: true

class SyntheticRecord < ApplicationRecord
  self.table_name = "synthetic_records"

  belongs_to :project

  validates :name, :category, presence: true
  validates :sequence, numericality: {only_integer: true}
end
