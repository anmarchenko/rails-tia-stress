# frozen_string_literal: true

module WorkloadPaths
  class Path0056
    INDEX = 56
    MODEL_OFFSETS = [30, 91, 0, 182, 115, 191, 144, 178, 55, 73, 4].freeze
    SALT = 35588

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
