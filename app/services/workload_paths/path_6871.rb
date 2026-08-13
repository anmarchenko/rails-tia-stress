# frozen_string_literal: true

module WorkloadPaths
  class Path6871
    INDEX = 6871
    MODEL_OFFSETS = [182, 62, 43, 70, 97, 104, 154, 14, 120, 189, 49, 196].freeze
    SALT = 28329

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
