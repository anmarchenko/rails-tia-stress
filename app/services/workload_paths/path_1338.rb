# frozen_string_literal: true

module WorkloadPaths
  class Path1338
    INDEX = 1338
    MODEL_OFFSETS = [115, 178, 131, 137, 63, 126, 109, 150, 182].freeze
    SALT = 43205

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
