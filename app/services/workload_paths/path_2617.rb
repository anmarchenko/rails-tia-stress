# frozen_string_literal: true

module WorkloadPaths
  class Path2617
    INDEX = 2617
    MODEL_OFFSETS = [55, 16, 49, 129, 78, 150, 160, 105, 116, 155, 57].freeze
    SALT = 16865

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
