# frozen_string_literal: true

module WorkloadPaths
  class Path0125
    INDEX = 125
    MODEL_OFFSETS = [123, 135, 7, 154, 53, 116, 10, 124, 59, 81].freeze
    SALT = 50126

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
