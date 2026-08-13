# frozen_string_literal: true

module WorkloadPaths
  class Path0948
    INDEX = 948
    MODEL_OFFSETS = [65, 187, 143, 159, 147, 120, 158, 47, 4, 112, 122].freeze
    SALT = 30548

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
