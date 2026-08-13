# frozen_string_literal: true

module WorkloadPaths
  class Path3666
    INDEX = 3666
    MODEL_OFFSETS = [65, 56, 45, 102, 42, 18, 92, 78, 57, 109, 174, 75].freeze
    SALT = 21883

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
