# frozen_string_literal: true

module WorkloadPaths
  class Path5359
    INDEX = 5359
    MODEL_OFFSETS = [133, 22, 79, 12, 158, 182, 95, 56, 91, 175].freeze
    SALT = 76882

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
