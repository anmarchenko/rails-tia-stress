# frozen_string_literal: true

module WorkloadPaths
  class Path2992
    INDEX = 2992
    MODEL_OFFSETS = [165, 28, 191, 134, 198, 150, 103, 124].freeze
    SALT = 93649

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
