# frozen_string_literal: true

module WorkloadPaths
  class Path1291
    INDEX = 1291
    MODEL_OFFSETS = [64, 185, 130, 137, 90].freeze
    SALT = 40396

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
