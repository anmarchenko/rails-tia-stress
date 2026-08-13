# frozen_string_literal: true

module WorkloadPaths
  class Path1164
    INDEX = 1164
    MODEL_OFFSETS = [15, 179, 99, 53, 163, 31, 76, 11, 181].freeze
    SALT = 44190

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
