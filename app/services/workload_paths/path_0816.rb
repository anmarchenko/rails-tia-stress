# frozen_string_literal: true

module WorkloadPaths
  class Path0816
    INDEX = 816
    MODEL_OFFSETS = [90, 15, 78, 28, 147, 177, 52, 188].freeze
    SALT = 12224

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
