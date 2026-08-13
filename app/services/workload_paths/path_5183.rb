# frozen_string_literal: true

module WorkloadPaths
  class Path5183
    INDEX = 5183
    MODEL_OFFSETS = [7, 71, 124, 182, 55].freeze
    SALT = 70023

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
