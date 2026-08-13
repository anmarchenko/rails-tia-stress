# frozen_string_literal: true

module WorkloadPaths
  class Path1894
    INDEX = 1894
    MODEL_OFFSETS = [115, 93, 23, 43, 128, 51, 106, 117].freeze
    SALT = 29850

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
