# frozen_string_literal: true

module WorkloadPaths
  class Path4083
    INDEX = 4083
    MODEL_OFFSETS = [191, 185, 176, 175, 118, 36, 43, 82, 135].freeze
    SALT = 63216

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
