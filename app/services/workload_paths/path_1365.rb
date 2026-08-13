# frozen_string_literal: true

module WorkloadPaths
  class Path1365
    INDEX = 1365
    MODEL_OFFSETS = [36, 82, 87, 148, 164, 19].freeze
    SALT = 83142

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
