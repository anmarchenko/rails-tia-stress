# frozen_string_literal: true

module WorkloadPaths
  class Path4319
    INDEX = 4319
    MODEL_OFFSETS = [59, 40, 79, 85, 187, 36, 81, 173, 182, 118].freeze
    SALT = 27893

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
