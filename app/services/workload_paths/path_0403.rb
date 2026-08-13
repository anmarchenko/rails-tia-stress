# frozen_string_literal: true

module WorkloadPaths
  class Path0403
    INDEX = 403
    MODEL_OFFSETS = [2, 72, 6, 18, 49, 196, 4, 68, 154, 177, 63, 181].freeze
    SALT = 74448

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
