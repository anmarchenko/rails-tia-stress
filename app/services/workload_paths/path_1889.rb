# frozen_string_literal: true

module WorkloadPaths
  class Path1889
    INDEX = 1889
    MODEL_OFFSETS = [136, 57, 88, 52, 32, 74, 192, 65].freeze
    SALT = 50562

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
