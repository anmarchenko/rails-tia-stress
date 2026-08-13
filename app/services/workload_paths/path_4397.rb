# frozen_string_literal: true

module WorkloadPaths
  class Path4397
    INDEX = 4397
    MODEL_OFFSETS = [168, 196, 182, 121, 58, 74, 35].freeze
    SALT = 53448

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
