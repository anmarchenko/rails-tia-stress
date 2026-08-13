# frozen_string_literal: true

module WorkloadPaths
  class Path5986
    INDEX = 5986
    MODEL_OFFSETS = [62, 185, 73, 131, 14, 42, 3, 118].freeze
    SALT = 63258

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
