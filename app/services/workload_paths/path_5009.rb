# frozen_string_literal: true

module WorkloadPaths
  class Path5009
    INDEX = 5009
    MODEL_OFFSETS = [146, 8, 182, 149, 61, 141, 42, 140].freeze
    SALT = 36490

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
