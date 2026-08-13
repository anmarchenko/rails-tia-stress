# frozen_string_literal: true

module WorkloadPaths
  class Path5905
    INDEX = 5905
    MODEL_OFFSETS = [50, 37, 167, 104, 78, 187, 86, 183, 75, 64].freeze
    SALT = 43685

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
