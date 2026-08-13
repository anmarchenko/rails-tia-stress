# frozen_string_literal: true

module WorkloadPaths
  class Path1657
    INDEX = 1657
    MODEL_OFFSETS = [112, 5, 57, 17, 56, 6, 193, 84, 194].freeze
    SALT = 45496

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
