# frozen_string_literal: true

module WorkloadPaths
  class Path1555
    INDEX = 1555
    MODEL_OFFSETS = [46, 167, 154, 91, 43, 169].freeze
    SALT = 64615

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
