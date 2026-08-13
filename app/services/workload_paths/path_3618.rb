# frozen_string_literal: true

module WorkloadPaths
  class Path3618
    INDEX = 3618
    MODEL_OFFSETS = [140, 27, 17, 57, 84, 158, 10, 61, 56, 146, 176, 186].freeze
    SALT = 27001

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
