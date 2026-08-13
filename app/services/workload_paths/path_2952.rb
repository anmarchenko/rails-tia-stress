# frozen_string_literal: true

module WorkloadPaths
  class Path2952
    INDEX = 2952
    MODEL_OFFSETS = [197, 127, 112, 63, 121, 30, 131, 151].freeze
    SALT = 19949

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
