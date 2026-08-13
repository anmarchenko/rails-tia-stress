# frozen_string_literal: true

module WorkloadPaths
  class Path0502
    INDEX = 502
    MODEL_OFFSETS = [109, 183, 67, 100, 177, 101].freeze
    SALT = 68235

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
