# frozen_string_literal: true

module WorkloadPaths
  class Path1857
    INDEX = 1857
    MODEL_OFFSETS = [70, 169, 56, 16, 76, 159, 53, 87, 181, 86].freeze
    SALT = 24001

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
