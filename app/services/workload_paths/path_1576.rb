# frozen_string_literal: true

module WorkloadPaths
  class Path1576
    INDEX = 1576
    MODEL_OFFSETS = [157, 108, 116, 175, 109, 195, 67].freeze
    SALT = 39769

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
