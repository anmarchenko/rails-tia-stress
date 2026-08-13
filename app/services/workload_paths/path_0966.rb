# frozen_string_literal: true

module WorkloadPaths
  class Path0966
    INDEX = 966
    MODEL_OFFSETS = [172, 197, 107, 165, 126, 139, 149, 138, 34].freeze
    SALT = 52338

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
