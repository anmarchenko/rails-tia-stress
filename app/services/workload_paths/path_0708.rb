# frozen_string_literal: true

module WorkloadPaths
  class Path0708
    INDEX = 708
    MODEL_OFFSETS = [50, 22, 54, 87, 90, 109, 30, 107, 53, 165].freeze
    SALT = 63734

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
