# frozen_string_literal: true

module WorkloadPaths
  class Path3331
    INDEX = 3331
    MODEL_OFFSETS = [30, 101, 48, 157, 114, 130, 197, 64, 0, 60].freeze
    SALT = 49351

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
