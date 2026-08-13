# frozen_string_literal: true

module WorkloadPaths
  class Path2128
    INDEX = 2128
    MODEL_OFFSETS = [95, 197, 2, 164, 158, 31, 127, 94, 156, 132, 176].freeze
    SALT = 90556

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
