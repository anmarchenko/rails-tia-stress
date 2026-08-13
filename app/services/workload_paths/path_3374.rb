# frozen_string_literal: true

module WorkloadPaths
  class Path3374
    INDEX = 3374
    MODEL_OFFSETS = [51, 112, 133, 160, 173, 24, 87, 19, 156].freeze
    SALT = 91645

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
