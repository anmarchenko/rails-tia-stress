# frozen_string_literal: true

module WorkloadPaths
  class Path0510
    INDEX = 510
    MODEL_OFFSETS = [27, 20, 137, 57, 147, 190, 40, 109, 118, 106, 177].freeze
    SALT = 57153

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
