# frozen_string_literal: true

module WorkloadPaths
  class Path1258
    INDEX = 1258
    MODEL_OFFSETS = [57, 160, 14, 106, 170, 32, 126, 95].freeze
    SALT = 57579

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
