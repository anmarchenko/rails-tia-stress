# frozen_string_literal: true

module WorkloadPaths
  class Path3883
    INDEX = 3883
    MODEL_OFFSETS = [52, 172, 173, 82, 105, 67, 27].freeze
    SALT = 93113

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
