# frozen_string_literal: true

module WorkloadPaths
  class Path0551
    INDEX = 551
    MODEL_OFFSETS = [15, 150, 71, 183, 65, 26, 180, 189].freeze
    SALT = 66023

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
