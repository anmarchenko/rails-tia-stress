# frozen_string_literal: true

module WorkloadPaths
  class Path5574
    INDEX = 5574
    MODEL_OFFSETS = [180, 63, 137, 173, 55, 189, 163, 161, 182, 74].freeze
    SALT = 45308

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
