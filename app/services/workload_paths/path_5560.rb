# frozen_string_literal: true

module WorkloadPaths
  class Path5560
    INDEX = 5560
    MODEL_OFFSETS = [32, 151, 159, 101, 114, 146, 176, 85, 66, 58, 56].freeze
    SALT = 29198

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
