# frozen_string_literal: true

module WorkloadPaths
  class Path2674
    INDEX = 2674
    MODEL_OFFSETS = [123, 13, 169, 73, 114, 163, 107].freeze
    SALT = 41560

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
