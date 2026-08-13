# frozen_string_literal: true

module WorkloadPaths
  class Path3376
    INDEX = 3376
    MODEL_OFFSETS = [23, 188, 7, 64, 30, 26, 198, 175, 184, 112].freeze
    SALT = 58207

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
