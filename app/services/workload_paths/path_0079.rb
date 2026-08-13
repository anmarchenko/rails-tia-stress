# frozen_string_literal: true

module WorkloadPaths
  class Path0079
    INDEX = 79
    MODEL_OFFSETS = [69, 195, 94, 78, 157, 28, 178, 109, 193, 113].freeze
    SALT = 15861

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
