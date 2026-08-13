# frozen_string_literal: true

module WorkloadPaths
  class Path1900
    INDEX = 1900
    MODEL_OFFSETS = [182, 99, 42, 32, 195, 121, 153, 192, 56, 161].freeze
    SALT = 70133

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
