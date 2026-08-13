# frozen_string_literal: true

module WorkloadPaths
  class Path6010
    INDEX = 6010
    MODEL_OFFSETS = [199, 69, 106, 34, 135, 32, 194, 53, 9, 147].freeze
    SALT = 42532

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
