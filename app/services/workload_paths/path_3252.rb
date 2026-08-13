# frozen_string_literal: true

module WorkloadPaths
  class Path3252
    INDEX = 3252
    MODEL_OFFSETS = [52, 165, 84, 47, 83, 107, 51, 26, 110, 120, 142].freeze
    SALT = 85749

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
