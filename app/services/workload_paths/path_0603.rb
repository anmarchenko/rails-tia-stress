# frozen_string_literal: true

module WorkloadPaths
  class Path0603
    INDEX = 603
    MODEL_OFFSETS = [2, 49, 0, 144, 32, 19, 159, 17, 80].freeze
    SALT = 55069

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
