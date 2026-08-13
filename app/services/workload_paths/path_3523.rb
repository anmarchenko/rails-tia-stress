# frozen_string_literal: true

module WorkloadPaths
  class Path3523
    INDEX = 3523
    MODEL_OFFSETS = [122, 154, 94, 68, 83, 191, 87, 1, 182, 93, 127, 137].freeze
    SALT = 39551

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
