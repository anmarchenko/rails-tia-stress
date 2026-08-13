# frozen_string_literal: true

module WorkloadPaths
  class Path5188
    INDEX = 5188
    MODEL_OFFSETS = [95, 132, 113, 79, 187, 55, 193, 153].freeze
    SALT = 15810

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
