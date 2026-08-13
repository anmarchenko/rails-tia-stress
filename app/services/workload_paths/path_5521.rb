# frozen_string_literal: true

module WorkloadPaths
  class Path5521
    INDEX = 5521
    MODEL_OFFSETS = [98, 81, 120, 1, 56, 69, 111, 14].freeze
    SALT = 18818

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
