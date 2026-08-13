# frozen_string_literal: true

module WorkloadPaths
  class Path1206
    INDEX = 1206
    MODEL_OFFSETS = [193, 22, 5, 85, 54, 77, 88, 173, 110].freeze
    SALT = 96493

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
