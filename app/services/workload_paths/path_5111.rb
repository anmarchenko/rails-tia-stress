# frozen_string_literal: true

module WorkloadPaths
  class Path5111
    INDEX = 5111
    MODEL_OFFSETS = [170, 110, 83, 160, 65, 177, 120].freeze
    SALT = 79929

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
