# frozen_string_literal: true

module WorkloadPaths
  class Path5945
    INDEX = 5945
    MODEL_OFFSETS = [15, 144, 106, 1, 38, 163, 53, 90, 34].freeze
    SALT = 28918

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
