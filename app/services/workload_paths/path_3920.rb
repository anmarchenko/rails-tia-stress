# frozen_string_literal: true

module WorkloadPaths
  class Path3920
    INDEX = 3920
    MODEL_OFFSETS = [54, 20, 167, 194, 31, 181, 30, 119, 159, 113].freeze
    SALT = 20968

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
