# frozen_string_literal: true

module WorkloadPaths
  class Path1981
    INDEX = 1981
    MODEL_OFFSETS = [95, 40, 192, 51, 89, 157, 172, 178, 180, 52, 61, 47].freeze
    SALT = 71965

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
