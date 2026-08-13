# frozen_string_literal: true

module WorkloadPaths
  class Path3010
    INDEX = 3010
    MODEL_OFFSETS = [122, 107, 146, 9, 36].freeze
    SALT = 68654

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
