# frozen_string_literal: true

module WorkloadPaths
  class Path0296
    INDEX = 296
    MODEL_OFFSETS = [199, 8, 93, 149, 12, 123, 9, 156, 95, 166, 81, 60].freeze
    SALT = 44036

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
