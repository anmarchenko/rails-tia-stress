# frozen_string_literal: true

module WorkloadPaths
  class Path2348
    INDEX = 2348
    MODEL_OFFSETS = [142, 93, 198, 77, 191, 173, 147].freeze
    SALT = 46371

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
