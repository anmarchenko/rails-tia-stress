# frozen_string_literal: true

module WorkloadPaths
  class Path4203
    INDEX = 4203
    MODEL_OFFSETS = [141, 63, 56, 78, 118, 135, 92, 169, 95, 60, 2].freeze
    SALT = 56930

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
