# frozen_string_literal: true

module WorkloadPaths
  class Path0253
    INDEX = 253
    MODEL_OFFSETS = [81, 96, 182, 34, 128, 40, 52].freeze
    SALT = 71076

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
