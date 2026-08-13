# frozen_string_literal: true

module WorkloadPaths
  class Path4548
    INDEX = 4548
    MODEL_OFFSETS = [95, 150, 34, 124, 173, 147, 71, 107].freeze
    SALT = 82155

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
