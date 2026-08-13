# frozen_string_literal: true

module WorkloadPaths
  class Path3691
    INDEX = 3691
    MODEL_OFFSETS = [148, 71, 126, 133, 54, 90].freeze
    SALT = 71029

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
