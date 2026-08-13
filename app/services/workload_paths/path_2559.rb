# frozen_string_literal: true

module WorkloadPaths
  class Path2559
    INDEX = 2559
    MODEL_OFFSETS = [102, 158, 120, 146, 178, 164, 129, 56, 26, 30, 175, 149].freeze
    SALT = 86432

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
