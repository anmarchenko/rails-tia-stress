# frozen_string_literal: true

module WorkloadPaths
  class Path4050
    INDEX = 4050
    MODEL_OFFSETS = [78, 49, 147, 161, 37, 162, 178, 119, 186, 163].freeze
    SALT = 59044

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
