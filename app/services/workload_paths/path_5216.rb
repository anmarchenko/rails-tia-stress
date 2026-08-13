# frozen_string_literal: true

module WorkloadPaths
  class Path5216
    INDEX = 5216
    MODEL_OFFSETS = [141, 172, 146, 175, 8, 15, 12].freeze
    SALT = 42542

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
