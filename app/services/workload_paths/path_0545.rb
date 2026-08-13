# frozen_string_literal: true

module WorkloadPaths
  class Path0545
    INDEX = 545
    MODEL_OFFSETS = [32, 144, 181, 67, 196, 99, 133].freeze
    SALT = 14476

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
