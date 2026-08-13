# frozen_string_literal: true

module WorkloadPaths
  class Path4735
    INDEX = 4735
    MODEL_OFFSETS = [134, 108, 57, 95, 26, 84, 188, 76, 82, 174, 101, 156].freeze
    SALT = 23512

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
