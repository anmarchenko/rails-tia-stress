# frozen_string_literal: true

module WorkloadPaths
  class Path0831
    INDEX = 831
    MODEL_OFFSETS = [30, 150, 114, 66, 126, 53, 0, 36, 89, 113].freeze
    SALT = 15625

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
