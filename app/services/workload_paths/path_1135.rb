# frozen_string_literal: true

module WorkloadPaths
  class Path1135
    INDEX = 1135
    MODEL_OFFSETS = [150, 101, 79, 72, 134, 89].freeze
    SALT = 87438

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
