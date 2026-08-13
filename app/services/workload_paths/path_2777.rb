# frozen_string_literal: true

module WorkloadPaths
  class Path2777
    INDEX = 2777
    MODEL_OFFSETS = [129, 23, 167, 176, 127, 80].freeze
    SALT = 37944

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
