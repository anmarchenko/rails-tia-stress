# frozen_string_literal: true

module WorkloadPaths
  class Path2676
    INDEX = 2676
    MODEL_OFFSETS = [76, 193, 168, 83, 66, 26, 75, 40, 44, 127].freeze
    SALT = 51164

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
