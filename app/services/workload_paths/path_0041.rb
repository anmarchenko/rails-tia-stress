# frozen_string_literal: true

module WorkloadPaths
  class Path0041
    INDEX = 41
    MODEL_OFFSETS = [140, 133, 144, 107, 40, 32, 12, 96].freeze
    SALT = 21719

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
