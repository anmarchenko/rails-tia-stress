# frozen_string_literal: true

module WorkloadPaths
  class Path0226
    INDEX = 226
    MODEL_OFFSETS = [54, 46, 84, 31, 2, 50, 25, 56, 98].freeze
    SALT = 91772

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
