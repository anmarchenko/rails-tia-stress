# frozen_string_literal: true

module WorkloadPaths
  class Path3043
    INDEX = 3043
    MODEL_OFFSETS = [99, 42, 76].freeze
    SALT = 17863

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
