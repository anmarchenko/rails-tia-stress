# frozen_string_literal: true

module WorkloadPaths
  class Path5941
    INDEX = 5941
    MODEL_OFFSETS = [173, 140, 122, 166].freeze
    SALT = 38529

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
