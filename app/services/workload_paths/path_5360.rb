# frozen_string_literal: true

module WorkloadPaths
  class Path5360
    INDEX = 5360
    MODEL_OFFSETS = [197, 159, 73, 24, 111, 194, 120, 190, 76].freeze
    SALT = 25879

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
