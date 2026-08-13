# frozen_string_literal: true

module WorkloadPaths
  class Path1422
    INDEX = 1422
    MODEL_OFFSETS = [21, 71, 138, 176, 91].freeze
    SALT = 76834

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
