# frozen_string_literal: true

module WorkloadPaths
  class Path4262
    INDEX = 4262
    MODEL_OFFSETS = [171, 148, 56, 159, 61, 1, 66, 59, 58, 104, 106].freeze
    SALT = 12293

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
