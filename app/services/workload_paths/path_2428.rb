# frozen_string_literal: true

module WorkloadPaths
  class Path2428
    INDEX = 2428
    MODEL_OFFSETS = [114, 71, 50, 27].freeze
    SALT = 19143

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
