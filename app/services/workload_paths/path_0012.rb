# frozen_string_literal: true

module WorkloadPaths
  class Path0012
    INDEX = 12
    MODEL_OFFSETS = [84, 23, 105, 106, 196, 11, 26].freeze
    SALT = 54610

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
