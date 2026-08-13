# frozen_string_literal: true

module WorkloadPaths
  class Path4811
    INDEX = 4811
    MODEL_OFFSETS = [10, 18, 131, 11, 102, 171, 120, 119, 0, 196, 114].freeze
    SALT = 51944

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
