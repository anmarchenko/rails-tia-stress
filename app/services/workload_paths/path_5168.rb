# frozen_string_literal: true

module WorkloadPaths
  class Path5168
    INDEX = 5168
    MODEL_OFFSETS = [90, 11, 167, 163, 99, 15, 101, 144, 197, 55, 154].freeze
    SALT = 13194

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
