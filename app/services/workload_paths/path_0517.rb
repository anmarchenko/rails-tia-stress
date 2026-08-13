# frozen_string_literal: true

module WorkloadPaths
  class Path0517
    INDEX = 517
    MODEL_OFFSETS = [116, 74, 38, 131, 175, 0, 109].freeze
    SALT = 86348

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
