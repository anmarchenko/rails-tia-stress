# frozen_string_literal: true

module WorkloadPaths
  class Path0159
    INDEX = 159
    MODEL_OFFSETS = [34, 154, 118, 183, 166, 158, 134, 191, 90].freeze
    SALT = 59569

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
