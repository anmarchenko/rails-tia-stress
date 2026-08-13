# frozen_string_literal: true

module WorkloadPaths
  class Path3375
    INDEX = 3375
    MODEL_OFFSETS = [114, 161, 150, 36, 174, 60, 149].freeze
    SALT = 57352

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
