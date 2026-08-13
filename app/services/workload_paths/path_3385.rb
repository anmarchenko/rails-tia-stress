# frozen_string_literal: true

module WorkloadPaths
  class Path3385
    INDEX = 3385
    MODEL_OFFSETS = [34, 121, 168, 147, 184, 185, 70].freeze
    SALT = 43008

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
