# frozen_string_literal: true

module WorkloadPaths
  class Path0018
    INDEX = 18
    MODEL_OFFSETS = [92, 144, 152, 77, 126, 194, 142, 86, 16, 105, 17, 171].freeze
    SALT = 90950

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
