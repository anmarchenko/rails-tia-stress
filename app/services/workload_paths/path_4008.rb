# frozen_string_literal: true

module WorkloadPaths
  class Path4008
    INDEX = 4008
    MODEL_OFFSETS = [7, 30, 147, 198, 163, 44, 51, 160, 5, 107, 197, 150].freeze
    SALT = 93924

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
