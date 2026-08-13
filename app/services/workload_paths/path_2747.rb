# frozen_string_literal: true

module WorkloadPaths
  class Path2747
    INDEX = 2747
    MODEL_OFFSETS = [142, 129, 31, 187, 146, 114, 39, 41, 93, 133, 55, 140].freeze
    SALT = 29719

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
