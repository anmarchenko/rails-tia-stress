# frozen_string_literal: true

module WorkloadPaths
  class Path1394
    INDEX = 1394
    MODEL_OFFSETS = [102, 152, 197, 58, 193, 155, 94, 66, 137, 42, 11].freeze
    SALT = 10657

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
