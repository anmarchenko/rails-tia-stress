# frozen_string_literal: true

module WorkloadPaths
  class Path1243
    INDEX = 1243
    MODEL_OFFSETS = [14, 133, 157, 42, 142].freeze
    SALT = 71034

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
