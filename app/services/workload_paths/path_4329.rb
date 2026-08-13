# frozen_string_literal: true

module WorkloadPaths
  class Path4329
    INDEX = 4329
    MODEL_OFFSETS = [59, 115, 183, 128, 189, 118, 152, 133, 97, 31, 158, 188].freeze
    SALT = 36026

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
