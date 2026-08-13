# frozen_string_literal: true

module WorkloadPaths
  class Path4534
    INDEX = 4534
    MODEL_OFFSETS = [96, 7, 110, 133, 176, 18, 69].freeze
    SALT = 76498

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
