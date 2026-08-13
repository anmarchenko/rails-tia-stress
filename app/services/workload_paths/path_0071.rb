# frozen_string_literal: true

module WorkloadPaths
  class Path0071
    INDEX = 71
    MODEL_OFFSETS = [199, 57, 156, 149, 198, 70, 161, 189, 179, 4, 195, 116].freeze
    SALT = 47700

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
