# frozen_string_literal: true

module WorkloadPaths
  class Path4690
    INDEX = 4690
    MODEL_OFFSETS = [7, 109, 89, 166, 105, 124, 165, 38, 33].freeze
    SALT = 68349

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
