# frozen_string_literal: true

module WorkloadPaths
  class Path2396
    INDEX = 2396
    MODEL_OFFSETS = [62, 195, 134, 171].freeze
    SALT = 92995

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
