# frozen_string_literal: true

module WorkloadPaths
  class Path1476
    INDEX = 1476
    MODEL_OFFSETS = [75, 36, 92, 68, 7].freeze
    SALT = 15231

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
