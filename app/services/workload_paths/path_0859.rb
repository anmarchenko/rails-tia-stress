# frozen_string_literal: true

module WorkloadPaths
  class Path0859
    INDEX = 859
    MODEL_OFFSETS = [58, 115, 19, 81].freeze
    SALT = 96308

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
