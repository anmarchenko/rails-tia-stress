# frozen_string_literal: true

module WorkloadPaths
  class Path0414
    INDEX = 414
    MODEL_OFFSETS = [0, 77, 73, 74, 89, 155, 13, 146, 130, 170, 151].freeze
    SALT = 10525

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
