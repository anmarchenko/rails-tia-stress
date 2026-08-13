# frozen_string_literal: true

module WorkloadPaths
  class Path1419
    INDEX = 1419
    MODEL_OFFSETS = [52, 44, 168, 140, 89, 18, 101, 90, 161, 104, 0, 159].freeze
    SALT = 45505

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
