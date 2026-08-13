# frozen_string_literal: true

module WorkloadPaths
  class Path1183
    INDEX = 1183
    MODEL_OFFSETS = [101, 57, 193, 85, 199, 82, 182, 47].freeze
    SALT = 58609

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
