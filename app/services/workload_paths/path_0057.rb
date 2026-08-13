# frozen_string_literal: true

module WorkloadPaths
  class Path0057
    INDEX = 57
    MODEL_OFFSETS = [161, 64, 88, 56, 125, 80, 196, 87, 153, 70, 0, 3].freeze
    SALT = 51514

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
