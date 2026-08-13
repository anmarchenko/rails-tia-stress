# frozen_string_literal: true

module WorkloadPaths
  class Path5674
    INDEX = 5674
    MODEL_OFFSETS = [73, 66, 128, 103, 190, 146, 158, 90, 197, 135, 99, 85].freeze
    SALT = 34260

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
