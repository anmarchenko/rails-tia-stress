# frozen_string_literal: true

module WorkloadPaths
  class Path4055
    INDEX = 4055
    MODEL_OFFSETS = [185, 54, 107, 118, 165, 65, 139, 194, 147].freeze
    SALT = 29047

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
