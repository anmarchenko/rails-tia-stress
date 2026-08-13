# frozen_string_literal: true

module WorkloadPaths
  class Path0313
    INDEX = 313
    MODEL_OFFSETS = [31, 39, 147, 60, 42, 158, 30, 172, 40, 112].freeze
    SALT = 13475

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
