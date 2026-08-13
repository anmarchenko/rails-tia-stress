# frozen_string_literal: true

module WorkloadPaths
  class Path0061
    INDEX = 61
    MODEL_OFFSETS = [159, 138, 60, 3, 195, 148, 57, 13, 102, 54].freeze
    SALT = 75689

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
