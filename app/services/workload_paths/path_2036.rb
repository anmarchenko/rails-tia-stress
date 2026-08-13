# frozen_string_literal: true

module WorkloadPaths
  class Path2036
    INDEX = 2036
    MODEL_OFFSETS = [155, 127, 134, 78, 35, 145, 104, 156, 112, 163, 7, 2].freeze
    SALT = 23223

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
