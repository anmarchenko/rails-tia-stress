# frozen_string_literal: true

module WorkloadPaths
  class Path4782
    INDEX = 4782
    MODEL_OFFSETS = [21, 181, 198, 133, 53, 37, 64, 110, 3, 79, 147].freeze
    SALT = 70445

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
