# frozen_string_literal: true

module WorkloadPaths
  class Path5239
    INDEX = 5239
    MODEL_OFFSETS = [38, 26, 53, 168].freeze
    SALT = 30987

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
