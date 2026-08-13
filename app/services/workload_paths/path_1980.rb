# frozen_string_literal: true

module WorkloadPaths
  class Path1980
    INDEX = 1980
    MODEL_OFFSETS = [155, 172, 21, 94, 177, 179, 169, 15, 33, 135].freeze
    SALT = 54139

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
