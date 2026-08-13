# frozen_string_literal: true

module WorkloadPaths
  class Path2948
    INDEX = 2948
    MODEL_OFFSETS = [179, 30, 132, 147, 125].freeze
    SALT = 74995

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
