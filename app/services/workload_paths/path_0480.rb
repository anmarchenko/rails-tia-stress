# frozen_string_literal: true

module WorkloadPaths
  class Path0480
    INDEX = 480
    MODEL_OFFSETS = [118, 79, 161, 127, 17].freeze
    SALT = 79440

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
