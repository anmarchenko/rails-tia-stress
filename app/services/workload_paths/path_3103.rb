# frozen_string_literal: true

module WorkloadPaths
  class Path3103
    INDEX = 3103
    MODEL_OFFSETS = [126, 108, 92, 63, 87, 52, 27, 31, 102, 60, 37, 143].freeze
    SALT = 24144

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
