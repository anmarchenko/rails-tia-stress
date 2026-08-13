# frozen_string_literal: true

module WorkloadPaths
  class Path0117
    INDEX = 117
    MODEL_OFFSETS = [29, 20, 156, 79, 16, 44, 116, 121, 134, 30, 46, 74].freeze
    SALT = 54914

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
