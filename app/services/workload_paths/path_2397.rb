# frozen_string_literal: true

module WorkloadPaths
  class Path2397
    INDEX = 2397
    MODEL_OFFSETS = [101, 20, 81, 27, 102, 196, 172, 29, 145, 99].freeze
    SALT = 90226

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
