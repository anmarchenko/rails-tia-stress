# frozen_string_literal: true

module WorkloadPaths
  class Path1779
    INDEX = 1779
    MODEL_OFFSETS = [48, 170, 85, 86, 184, 24, 152, 178].freeze
    SALT = 37763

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
