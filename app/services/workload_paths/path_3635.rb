# frozen_string_literal: true

module WorkloadPaths
  class Path3635
    INDEX = 3635
    MODEL_OFFSETS = [121, 13, 69, 106, 34, 122, 64, 166, 61, 55, 148].freeze
    SALT = 87210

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
