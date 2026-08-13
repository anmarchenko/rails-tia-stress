# frozen_string_literal: true

module WorkloadPaths
  class Path4766
    INDEX = 4766
    MODEL_OFFSETS = [165, 49, 63, 87, 48, 116, 127, 151].freeze
    SALT = 60684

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
