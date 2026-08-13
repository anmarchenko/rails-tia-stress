# frozen_string_literal: true

module WorkloadPaths
  class Path2328
    INDEX = 2328
    MODEL_OFFSETS = [11, 127, 178, 129, 92, 189, 65, 133, 106, 171, 95, 45].freeze
    SALT = 53115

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
