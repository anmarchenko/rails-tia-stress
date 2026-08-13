# frozen_string_literal: true

module WorkloadPaths
  class Path0626
    INDEX = 626
    MODEL_OFFSETS = [3, 34, 10, 15, 113, 129, 43, 107, 159, 29, 189, 25].freeze
    SALT = 15292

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
