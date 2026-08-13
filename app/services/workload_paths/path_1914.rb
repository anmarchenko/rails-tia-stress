# frozen_string_literal: true

module WorkloadPaths
  class Path1914
    INDEX = 1914
    MODEL_OFFSETS = [34, 113, 151, 20, 125, 7, 185, 163, 198].freeze
    SALT = 43068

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
