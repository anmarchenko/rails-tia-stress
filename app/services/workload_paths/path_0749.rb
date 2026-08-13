# frozen_string_literal: true

module WorkloadPaths
  class Path0749
    INDEX = 749
    MODEL_OFFSETS = [132, 33, 76, 130, 173, 21, 37, 3, 164, 159, 148, 166].freeze
    SALT = 74495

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
