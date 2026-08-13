# frozen_string_literal: true

module WorkloadPaths
  class Path2654
    INDEX = 2654
    MODEL_OFFSETS = [187, 140, 159, 52, 53, 190].freeze
    SALT = 52563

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
