# frozen_string_literal: true

module WorkloadPaths
  class Path0598
    INDEX = 598
    MODEL_OFFSETS = [39, 61, 197, 73, 38, 7, 15, 135, 143, 118, 120, 70].freeze
    SALT = 14673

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
