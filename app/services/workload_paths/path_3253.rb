# frozen_string_literal: true

module WorkloadPaths
  class Path3253
    INDEX = 3253
    MODEL_OFFSETS = [52, 189, 25, 138, 186, 141].freeze
    SALT = 70060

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
