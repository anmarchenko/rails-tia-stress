# frozen_string_literal: true

module WorkloadPaths
  class Path3936
    INDEX = 3936
    MODEL_OFFSETS = [126, 127, 179, 11, 166, 85, 150, 94, 95, 135].freeze
    SALT = 19319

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
