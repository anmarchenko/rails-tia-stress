# frozen_string_literal: true

module WorkloadPaths
  class Path0753
    INDEX = 753
    MODEL_OFFSETS = [62, 52, 187, 82, 130, 81, 50, 80, 33, 152].freeze
    SALT = 37342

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
