# frozen_string_literal: true

module WorkloadPaths
  class Path0288
    INDEX = 288
    MODEL_OFFSETS = [92, 55, 182, 78, 87, 24, 123, 2, 19].freeze
    SALT = 14423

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
