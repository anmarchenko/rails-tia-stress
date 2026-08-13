# frozen_string_literal: true

module WorkloadPaths
  class Path4748
    INDEX = 4748
    MODEL_OFFSETS = [183, 141, 16, 147, 23, 178, 163, 28, 63, 117].freeze
    SALT = 55322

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
