# frozen_string_literal: true

module WorkloadPaths
  class Path4896
    INDEX = 4896
    MODEL_OFFSETS = [2, 95, 42, 131, 156, 71, 56, 26, 10, 116, 30, 148].freeze
    SALT = 82949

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
