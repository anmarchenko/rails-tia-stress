# frozen_string_literal: true

module WorkloadPaths
  class Path5939
    INDEX = 5939
    MODEL_OFFSETS = [32, 55, 193, 167, 165, 66, 175, 94, 138, 47].freeze
    SALT = 92998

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
