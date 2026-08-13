# frozen_string_literal: true

module WorkloadPaths
  class Path1654
    INDEX = 1654
    MODEL_OFFSETS = [47, 30, 14, 117, 143, 157, 25, 27, 144, 53, 89].freeze
    SALT = 13322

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
