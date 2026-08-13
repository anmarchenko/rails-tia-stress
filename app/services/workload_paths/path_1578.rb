# frozen_string_literal: true

module WorkloadPaths
  class Path1578
    INDEX = 1578
    MODEL_OFFSETS = [84, 69, 87, 21, 177, 55, 88, 197, 53, 9, 126, 199].freeze
    SALT = 63721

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
