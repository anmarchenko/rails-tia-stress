# frozen_string_literal: true

module WorkloadPaths
  class Path0251
    INDEX = 251
    MODEL_OFFSETS = [50, 45, 6, 183, 164, 102, 31, 34, 114, 17, 166].freeze
    SALT = 97240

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
