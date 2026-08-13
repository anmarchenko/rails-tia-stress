# frozen_string_literal: true

module WorkloadPaths
  class Path5693
    INDEX = 5693
    MODEL_OFFSETS = [100, 131, 109, 184, 78, 121, 12, 92].freeze
    SALT = 71376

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
