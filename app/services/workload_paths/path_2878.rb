# frozen_string_literal: true

module WorkloadPaths
  class Path2878
    INDEX = 2878
    MODEL_OFFSETS = [193, 77, 155, 163].freeze
    SALT = 84326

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
