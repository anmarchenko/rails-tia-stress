# frozen_string_literal: true

module WorkloadPaths
  class Path0531
    INDEX = 531
    MODEL_OFFSETS = [40, 130, 182, 166, 70, 199, 127].freeze
    SALT = 85708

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
