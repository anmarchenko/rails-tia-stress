# frozen_string_literal: true

module WorkloadPaths
  class Path5598
    INDEX = 5598
    MODEL_OFFSETS = [121, 170, 84, 30, 124, 17, 197, 179, 97, 183, 109, 76].freeze
    SALT = 55445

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
