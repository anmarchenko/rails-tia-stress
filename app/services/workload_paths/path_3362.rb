# frozen_string_literal: true

module WorkloadPaths
  class Path3362
    INDEX = 3362
    MODEL_OFFSETS = [161, 101, 30, 180, 13, 172, 130, 21, 169, 143, 38].freeze
    SALT = 60652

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
