# frozen_string_literal: true

module WorkloadPaths
  class Path1549
    INDEX = 1549
    MODEL_OFFSETS = [103, 180, 189, 65, 130, 133, 24, 100, 148, 195].freeze
    SALT = 43007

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
