# frozen_string_literal: true

module WorkloadPaths
  class Path2250
    INDEX = 2250
    MODEL_OFFSETS = [74, 97, 109, 104, 113, 34, 92, 161, 49].freeze
    SALT = 30882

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
