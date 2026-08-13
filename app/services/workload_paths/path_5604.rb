# frozen_string_literal: true

module WorkloadPaths
  class Path5604
    INDEX = 5604
    MODEL_OFFSETS = [139, 3, 80, 99, 2, 118, 197, 60, 109].freeze
    SALT = 47795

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
