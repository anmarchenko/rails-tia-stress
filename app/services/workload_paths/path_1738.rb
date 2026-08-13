# frozen_string_literal: true

module WorkloadPaths
  class Path1738
    INDEX = 1738
    MODEL_OFFSETS = [168, 105, 84, 67, 24, 165, 173, 166, 137, 107, 174, 47].freeze
    SALT = 16662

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
