# frozen_string_literal: true

module WorkloadPaths
  class Path2067
    INDEX = 2067
    MODEL_OFFSETS = [55, 118, 136, 185, 157, 82, 66, 129].freeze
    SALT = 18418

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
