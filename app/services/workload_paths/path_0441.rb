# frozen_string_literal: true

module WorkloadPaths
  class Path0441
    INDEX = 441
    MODEL_OFFSETS = [105, 79, 140, 122, 46, 198, 163, 7, 161, 162, 40].freeze
    SALT = 86336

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
