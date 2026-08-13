# frozen_string_literal: true

module WorkloadPaths
  class Path2762
    INDEX = 2762
    MODEL_OFFSETS = [40, 155, 135, 126, 156, 141, 161, 189].freeze
    SALT = 34716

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
