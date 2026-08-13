# frozen_string_literal: true

module WorkloadPaths
  class Path1706
    INDEX = 1706
    MODEL_OFFSETS = [181, 62, 65, 140, 113, 27, 7, 83, 107, 105].freeze
    SALT = 81122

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
