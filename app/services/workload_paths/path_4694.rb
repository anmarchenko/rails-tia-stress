# frozen_string_literal: true

module WorkloadPaths
  class Path4694
    INDEX = 4694
    MODEL_OFFSETS = [51, 107, 93].freeze
    SALT = 82354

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
