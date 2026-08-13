# frozen_string_literal: true

module WorkloadPaths
  class Path1453
    INDEX = 1453
    MODEL_OFFSETS = [52, 78, 197, 158, 153, 10, 190, 128].freeze
    SALT = 55889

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
