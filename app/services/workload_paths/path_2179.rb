# frozen_string_literal: true

module WorkloadPaths
  class Path2179
    INDEX = 2179
    MODEL_OFFSETS = [178, 70, 150, 91, 144, 44, 132, 161, 187, 29].freeze
    SALT = 89925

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
