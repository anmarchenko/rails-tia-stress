# frozen_string_literal: true

module WorkloadPaths
  class Path1105
    INDEX = 1105
    MODEL_OFFSETS = [16, 6, 96, 104, 189].freeze
    SALT = 31562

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
