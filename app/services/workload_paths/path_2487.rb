# frozen_string_literal: true

module WorkloadPaths
  class Path2487
    INDEX = 2487
    MODEL_OFFSETS = [104, 195, 74, 4, 27, 126, 77, 86].freeze
    SALT = 90679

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
