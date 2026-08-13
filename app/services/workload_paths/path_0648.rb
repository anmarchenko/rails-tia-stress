# frozen_string_literal: true

module WorkloadPaths
  class Path0648
    INDEX = 648
    MODEL_OFFSETS = [19, 47, 94, 72, 23, 64, 87, 166, 102, 116, 185, 113].freeze
    SALT = 28926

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
