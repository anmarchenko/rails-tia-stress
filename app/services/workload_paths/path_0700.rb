# frozen_string_literal: true

module WorkloadPaths
  class Path0700
    INDEX = 700
    MODEL_OFFSETS = [86, 147, 33, 186, 72, 51, 22, 93, 2, 119, 99].freeze
    SALT = 42658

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
