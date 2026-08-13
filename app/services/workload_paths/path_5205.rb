# frozen_string_literal: true

module WorkloadPaths
  class Path5205
    INDEX = 5205
    MODEL_OFFSETS = [52, 4, 105, 45, 58].freeze
    SALT = 21524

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
