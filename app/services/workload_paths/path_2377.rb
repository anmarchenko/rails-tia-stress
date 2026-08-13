# frozen_string_literal: true

module WorkloadPaths
  class Path2377
    INDEX = 2377
    MODEL_OFFSETS = [74, 172, 39, 58, 143, 150, 176, 146, 141].freeze
    SALT = 65031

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
