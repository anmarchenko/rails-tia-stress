# frozen_string_literal: true

module WorkloadPaths
  class Path3612
    INDEX = 3612
    MODEL_OFFSETS = [91, 187, 2, 105, 38, 11, 41, 27, 194, 47, 120, 190].freeze
    SALT = 55404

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
