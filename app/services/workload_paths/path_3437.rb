# frozen_string_literal: true

module WorkloadPaths
  class Path3437
    INDEX = 3437
    MODEL_OFFSETS = [144, 38, 25, 63, 149, 36, 29, 74].freeze
    SALT = 39801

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
