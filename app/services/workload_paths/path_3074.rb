# frozen_string_literal: true

module WorkloadPaths
  class Path3074
    INDEX = 3074
    MODEL_OFFSETS = [95, 45, 196, 82, 8, 73, 46, 151, 14, 47, 125, 155].freeze
    SALT = 20544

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
