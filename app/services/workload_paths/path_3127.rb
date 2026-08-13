# frozen_string_literal: true

module WorkloadPaths
  class Path3127
    INDEX = 3127
    MODEL_OFFSETS = [13, 52, 103, 0, 136, 151, 81, 126, 50, 172, 12].freeze
    SALT = 85346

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
