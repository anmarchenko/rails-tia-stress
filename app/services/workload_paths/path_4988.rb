# frozen_string_literal: true

module WorkloadPaths
  class Path4988
    INDEX = 4988
    MODEL_OFFSETS = [187, 199, 2, 150, 134].freeze
    SALT = 97994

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
