# frozen_string_literal: true

module WorkloadPaths
  class Path3017
    INDEX = 3017
    MODEL_OFFSETS = [72, 45, 5, 16, 11, 81, 99, 56, 105, 70, 120].freeze
    SALT = 11951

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
