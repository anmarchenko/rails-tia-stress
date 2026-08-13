# frozen_string_literal: true

module WorkloadPaths
  class Path0600
    INDEX = 600
    MODEL_OFFSETS = [33, 136, 32, 116, 199].freeze
    SALT = 68808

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
