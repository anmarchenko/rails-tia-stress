# frozen_string_literal: true

module WorkloadPaths
  class Path3862
    INDEX = 3862
    MODEL_OFFSETS = [109, 65, 85, 72, 21, 148, 61, 74, 115, 166].freeze
    SALT = 51855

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
