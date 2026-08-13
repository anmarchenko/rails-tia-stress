# frozen_string_literal: true

module WorkloadPaths
  class Path4817
    INDEX = 4817
    MODEL_OFFSETS = [105, 167, 98, 147, 153, 198, 154, 71, 16, 183, 18, 134].freeze
    SALT = 25686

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
