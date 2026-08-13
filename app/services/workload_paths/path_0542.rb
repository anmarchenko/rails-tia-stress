# frozen_string_literal: true

module WorkloadPaths
  class Path0542
    INDEX = 542
    MODEL_OFFSETS = [69, 115, 177, 133, 141, 145].freeze
    SALT = 62526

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
