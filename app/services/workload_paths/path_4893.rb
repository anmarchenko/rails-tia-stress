# frozen_string_literal: true

module WorkloadPaths
  class Path4893
    INDEX = 4893
    MODEL_OFFSETS = [159, 92, 79, 178, 143, 39, 103, 56, 19, 95, 53].freeze
    SALT = 86561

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
