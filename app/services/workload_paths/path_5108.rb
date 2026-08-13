# frozen_string_literal: true

module WorkloadPaths
  class Path5108
    INDEX = 5108
    MODEL_OFFSETS = [40, 107, 166, 137].freeze
    SALT = 23842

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
