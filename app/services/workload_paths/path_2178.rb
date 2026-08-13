# frozen_string_literal: true

module WorkloadPaths
  class Path2178
    INDEX = 2178
    MODEL_OFFSETS = [177, 12, 49, 65, 194, 20, 70, 187, 42, 110].freeze
    SALT = 43596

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
