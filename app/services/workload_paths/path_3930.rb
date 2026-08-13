# frozen_string_literal: true

module WorkloadPaths
  class Path3930
    INDEX = 3930
    MODEL_OFFSETS = [12, 138, 132, 129, 5, 0].freeze
    SALT = 75808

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
