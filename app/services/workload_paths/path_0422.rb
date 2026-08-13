# frozen_string_literal: true

module WorkloadPaths
  class Path0422
    INDEX = 422
    MODEL_OFFSETS = [80, 127, 189, 177, 151, 21, 75, 182, 87, 67, 15, 48].freeze
    SALT = 43346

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
