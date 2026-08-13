# frozen_string_literal: true

module WorkloadPaths
  class Path4216
    INDEX = 4216
    MODEL_OFFSETS = [38, 188, 15, 36, 71, 56, 60, 111, 55, 180, 78, 186].freeze
    SALT = 56085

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
