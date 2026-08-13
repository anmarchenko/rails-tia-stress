# frozen_string_literal: true

module WorkloadPaths
  class Path4845
    INDEX = 4845
    MODEL_OFFSETS = [156, 85, 24, 42, 44, 23, 59, 119, 133].freeze
    SALT = 86871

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
