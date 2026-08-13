# frozen_string_literal: true

module WorkloadPaths
  class Path0521
    INDEX = 521
    MODEL_OFFSETS = [117, 120, 122, 128, 1, 55].freeze
    SALT = 99011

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
