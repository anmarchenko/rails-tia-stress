# frozen_string_literal: true

module WorkloadPaths
  class Path0483
    INDEX = 483
    MODEL_OFFSETS = [111, 32, 188, 52, 20, 75, 0, 82].freeze
    SALT = 19039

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
