# frozen_string_literal: true

module WorkloadPaths
  class Path3996
    INDEX = 3996
    MODEL_OFFSETS = [183, 2, 195, 31, 1, 118, 48].freeze
    SALT = 50300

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
