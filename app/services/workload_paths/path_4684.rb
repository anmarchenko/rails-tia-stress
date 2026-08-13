# frozen_string_literal: true

module WorkloadPaths
  class Path4684
    INDEX = 4684
    MODEL_OFFSETS = [79, 183, 83, 60, 127, 71, 12, 164].freeze
    SALT = 19795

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
