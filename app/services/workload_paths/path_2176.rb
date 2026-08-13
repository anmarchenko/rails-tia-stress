# frozen_string_literal: true

module WorkloadPaths
  class Path2176
    INDEX = 2176
    MODEL_OFFSETS = [12, 118, 83, 21, 168, 31, 89, 158, 62, 43, 175].freeze
    SALT = 11285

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
