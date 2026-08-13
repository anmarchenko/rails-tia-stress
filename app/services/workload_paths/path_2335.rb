# frozen_string_literal: true

module WorkloadPaths
  class Path2335
    INDEX = 2335
    MODEL_OFFSETS = [21, 134, 184, 188, 111, 164].freeze
    SALT = 95745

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
