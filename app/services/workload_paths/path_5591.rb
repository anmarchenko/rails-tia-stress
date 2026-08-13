# frozen_string_literal: true

module WorkloadPaths
  class Path5591
    INDEX = 5591
    MODEL_OFFSETS = [190, 98, 135, 181, 118, 82, 90, 96, 177, 171, 71, 113].freeze
    SALT = 42063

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
