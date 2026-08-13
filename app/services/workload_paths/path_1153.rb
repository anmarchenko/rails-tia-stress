# frozen_string_literal: true

module WorkloadPaths
  class Path1153
    INDEX = 1153
    MODEL_OFFSETS = [58, 152, 123, 167, 164, 64, 163, 185, 189, 50].freeze
    SALT = 86533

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
