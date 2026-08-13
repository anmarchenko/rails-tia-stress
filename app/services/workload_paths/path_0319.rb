# frozen_string_literal: true

module WorkloadPaths
  class Path0319
    INDEX = 319
    MODEL_OFFSETS = [126, 35, 86, 89, 180, 118, 173, 43, 10].freeze
    SALT = 66586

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
