# frozen_string_literal: true

module WorkloadPaths
  class Path3232
    INDEX = 3232
    MODEL_OFFSETS = [97, 184, 31, 27, 191, 141, 145, 35, 176, 116, 85].freeze
    SALT = 62141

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
