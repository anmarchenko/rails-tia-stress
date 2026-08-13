# frozen_string_literal: true

module WorkloadPaths
  class Path0879
    INDEX = 879
    MODEL_OFFSETS = [61, 78, 57, 55, 120, 14, 4, 164, 38, 31, 178, 42].freeze
    SALT = 99032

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
