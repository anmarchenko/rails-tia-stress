# frozen_string_literal: true

module WorkloadPaths
  class Path1049
    INDEX = 1049
    MODEL_OFFSETS = [8, 188, 48, 77, 125, 3, 140, 37, 64].freeze
    SALT = 56699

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
