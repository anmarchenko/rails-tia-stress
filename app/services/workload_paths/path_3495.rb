# frozen_string_literal: true

module WorkloadPaths
  class Path3495
    INDEX = 3495
    MODEL_OFFSETS = [53, 94, 61, 165, 6, 32, 70, 78].freeze
    SALT = 85662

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
