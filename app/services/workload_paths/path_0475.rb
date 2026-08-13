# frozen_string_literal: true

module WorkloadPaths
  class Path0475
    INDEX = 475
    MODEL_OFFSETS = [182, 68, 15, 141, 158, 132, 180, 74, 25, 84].freeze
    SALT = 15893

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
