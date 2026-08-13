# frozen_string_literal: true

module WorkloadPaths
  class Path3301
    INDEX = 3301
    MODEL_OFFSETS = [12, 158, 97, 100, 33, 106, 134, 109, 93, 171, 163, 148].freeze
    SALT = 70518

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
