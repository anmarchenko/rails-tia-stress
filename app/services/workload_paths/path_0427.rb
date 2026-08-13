# frozen_string_literal: true

module WorkloadPaths
  class Path0427
    INDEX = 427
    MODEL_OFFSETS = [3, 26, 44, 138, 62, 42, 52, 190, 54, 121, 16, 65].freeze
    SALT = 26009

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
