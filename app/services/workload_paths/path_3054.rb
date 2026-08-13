# frozen_string_literal: true

module WorkloadPaths
  class Path3054
    INDEX = 3054
    MODEL_OFFSETS = [56, 53, 52, 165, 18, 191, 57].freeze
    SALT = 71594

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
