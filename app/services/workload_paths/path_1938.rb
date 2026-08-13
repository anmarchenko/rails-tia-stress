# frozen_string_literal: true

module WorkloadPaths
  class Path1938
    INDEX = 1938
    MODEL_OFFSETS = [22, 109, 69, 36, 24, 190, 58, 137, 171, 54, 75, 97].freeze
    SALT = 44475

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
