# frozen_string_literal: true

module WorkloadPaths
  class Path2804
    INDEX = 2804
    MODEL_OFFSETS = [134, 140, 89, 160, 31, 3, 186, 114].freeze
    SALT = 14172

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
