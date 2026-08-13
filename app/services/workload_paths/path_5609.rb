# frozen_string_literal: true

module WorkloadPaths
  class Path5609
    INDEX = 5609
    MODEL_OFFSETS = [6, 185, 59, 8, 174, 120, 74, 152].freeze
    SALT = 15139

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
