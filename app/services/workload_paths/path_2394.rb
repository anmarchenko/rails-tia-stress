# frozen_string_literal: true

module WorkloadPaths
  class Path2394
    INDEX = 2394
    MODEL_OFFSETS = [53, 89, 145, 166, 32, 140, 193].freeze
    SALT = 65414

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
