# frozen_string_literal: true

module WorkloadPaths
  class Path1403
    INDEX = 1403
    MODEL_OFFSETS = [72, 147, 2, 156, 180, 118].freeze
    SALT = 98938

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
