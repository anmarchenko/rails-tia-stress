# frozen_string_literal: true

module WorkloadPaths
  class Path4574
    INDEX = 4574
    MODEL_OFFSETS = [173, 61, 171, 36, 73, 95, 125].freeze
    SALT = 95246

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
