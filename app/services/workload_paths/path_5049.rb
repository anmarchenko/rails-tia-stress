# frozen_string_literal: true

module WorkloadPaths
  class Path5049
    INDEX = 5049
    MODEL_OFFSETS = [48, 51, 80, 159, 19, 26, 92].freeze
    SALT = 89005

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
