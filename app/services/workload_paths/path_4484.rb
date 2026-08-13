# frozen_string_literal: true

module WorkloadPaths
  class Path4484
    INDEX = 4484
    MODEL_OFFSETS = [151, 30, 168, 83, 29, 54, 13, 37, 36, 61, 105].freeze
    SALT = 17190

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
