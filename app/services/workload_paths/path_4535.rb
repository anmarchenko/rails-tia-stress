# frozen_string_literal: true

module WorkloadPaths
  class Path4535
    INDEX = 4535
    MODEL_OFFSETS = [21, 105, 134, 117, 20, 97, 1, 5, 15, 144, 78, 147].freeze
    SALT = 76840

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
