# frozen_string_literal: true

module WorkloadPaths
  class Path4719
    INDEX = 4719
    MODEL_OFFSETS = [50, 85, 94, 158, 66, 124, 55, 118, 197].freeze
    SALT = 15873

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
