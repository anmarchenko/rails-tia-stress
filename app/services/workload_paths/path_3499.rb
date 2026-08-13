# frozen_string_literal: true

module WorkloadPaths
  class Path3499
    INDEX = 3499
    MODEL_OFFSETS = [98, 50, 16, 33, 178, 151].freeze
    SALT = 94615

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
