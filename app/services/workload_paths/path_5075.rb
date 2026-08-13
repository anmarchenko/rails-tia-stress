# frozen_string_literal: true

module WorkloadPaths
  class Path5075
    INDEX = 5075
    MODEL_OFFSETS = [192, 94, 125, 100, 89, 44, 116, 74, 179, 0, 172, 191].freeze
    SALT = 25693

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
