# frozen_string_literal: true

module WorkloadPaths
  class Path1312
    INDEX = 1312
    MODEL_OFFSETS = [24, 99, 186, 78, 166, 0, 155, 50, 198, 144, 111].freeze
    SALT = 91685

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
