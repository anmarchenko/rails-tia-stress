# frozen_string_literal: true

module WorkloadPaths
  class Path0870
    INDEX = 870
    MODEL_OFFSETS = [69, 37, 193, 134, 9, 154, 131].freeze
    SALT = 16298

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
