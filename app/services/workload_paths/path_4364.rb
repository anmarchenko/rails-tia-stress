# frozen_string_literal: true

module WorkloadPaths
  class Path4364
    INDEX = 4364
    MODEL_OFFSETS = [137, 171, 123, 101, 147, 163, 28, 42, 50, 133, 122, 48].freeze
    SALT = 27054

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
