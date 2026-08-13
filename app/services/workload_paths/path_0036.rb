# frozen_string_literal: true

module WorkloadPaths
  class Path0036
    INDEX = 36
    MODEL_OFFSETS = [10, 114, 68, 143, 128, 35, 30].freeze
    SALT = 55285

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
