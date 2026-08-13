# frozen_string_literal: true

module WorkloadPaths
  class Path3263
    INDEX = 3263
    MODEL_OFFSETS = [5, 129, 150, 22, 62, 65, 11, 138, 26, 24, 181, 94].freeze
    SALT = 79284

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
