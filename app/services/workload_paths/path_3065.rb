# frozen_string_literal: true

module WorkloadPaths
  class Path3065
    INDEX = 3065
    MODEL_OFFSETS = [26, 64, 101, 194, 143, 186, 197, 31, 160, 24, 14, 38].freeze
    SALT = 83194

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
