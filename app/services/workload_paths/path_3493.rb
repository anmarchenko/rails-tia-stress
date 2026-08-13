# frozen_string_literal: true

module WorkloadPaths
  class Path3493
    INDEX = 3493
    MODEL_OFFSETS = [153, 146, 2, 38, 175, 75, 92, 162, 95, 182].freeze
    SALT = 19435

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
