# frozen_string_literal: true

module WorkloadPaths
  class Path3281
    INDEX = 3281
    MODEL_OFFSETS = [48, 75, 163, 123, 133, 108, 80, 17, 53, 199, 136].freeze
    SALT = 60507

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
