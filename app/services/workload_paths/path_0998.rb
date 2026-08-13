# frozen_string_literal: true

module WorkloadPaths
  class Path0998
    INDEX = 998
    MODEL_OFFSETS = [197, 190, 165, 81, 63, 120, 60, 109, 21].freeze
    SALT = 24723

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
