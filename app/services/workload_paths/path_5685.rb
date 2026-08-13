# frozen_string_literal: true

module WorkloadPaths
  class Path5685
    INDEX = 5685
    MODEL_OFFSETS = [137, 38, 19, 84, 16].freeze
    SALT = 80881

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
