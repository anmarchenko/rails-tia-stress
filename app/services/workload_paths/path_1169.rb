# frozen_string_literal: true

module WorkloadPaths
  class Path1169
    INDEX = 1169
    MODEL_OFFSETS = [36, 193, 109, 37, 127, 16, 93, 146, 168, 2, 25].freeze
    SALT = 77247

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
