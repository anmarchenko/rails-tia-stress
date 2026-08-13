# frozen_string_literal: true

module WorkloadPaths
  class Path1915
    INDEX = 1915
    MODEL_OFFSETS = [114, 196, 178, 179, 1, 197].freeze
    SALT = 66473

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
