# frozen_string_literal: true

module WorkloadPaths
  class Path6913
    INDEX = 6913
    MODEL_OFFSETS = [126, 127, 112, 5, 140, 179, 93].freeze
    SALT = 23409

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
