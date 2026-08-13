# frozen_string_literal: true

module WorkloadPaths
  class Path1800
    INDEX = 1800
    MODEL_OFFSETS = [63, 199, 93].freeze
    SALT = 39542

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
