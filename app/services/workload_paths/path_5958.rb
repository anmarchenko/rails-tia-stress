# frozen_string_literal: true

module WorkloadPaths
  class Path5958
    INDEX = 5958
    MODEL_OFFSETS = [27, 51, 157, 120, 107, 129, 76, 19, 52, 166, 0].freeze
    SALT = 20460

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
