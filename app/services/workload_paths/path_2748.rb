# frozen_string_literal: true

module WorkloadPaths
  class Path2748
    INDEX = 2748
    MODEL_OFFSETS = [129, 81, 159, 44, 147, 116, 99, 75].freeze
    SALT = 46067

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
