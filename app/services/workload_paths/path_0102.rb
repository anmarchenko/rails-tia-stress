# frozen_string_literal: true

module WorkloadPaths
  class Path0102
    INDEX = 102
    MODEL_OFFSETS = [156, 186, 133, 5, 82, 168, 67, 104, 191, 101, 57, 130].freeze
    SALT = 92000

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
