# frozen_string_literal: true

module WorkloadPaths
  class Path1417
    INDEX = 1417
    MODEL_OFFSETS = [56, 38, 25, 108, 16, 162, 66, 44, 152, 167, 29].freeze
    SALT = 25244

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
