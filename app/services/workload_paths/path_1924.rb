# frozen_string_literal: true

module WorkloadPaths
  class Path1924
    INDEX = 1924
    MODEL_OFFSETS = [21, 85, 123, 71, 45, 14, 77, 142, 82, 175, 170, 114].freeze
    SALT = 68069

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
