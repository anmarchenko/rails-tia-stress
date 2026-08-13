# frozen_string_literal: true

module WorkloadPaths
  class Path0927
    INDEX = 927
    MODEL_OFFSETS = [113, 45, 151, 29, 61, 100, 103, 126, 68, 165, 14, 133].freeze
    SALT = 50627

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
