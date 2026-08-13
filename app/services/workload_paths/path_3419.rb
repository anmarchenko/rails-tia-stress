# frozen_string_literal: true

module WorkloadPaths
  class Path3419
    INDEX = 3419
    MODEL_OFFSETS = [104, 97, 99, 177, 51, 42, 77, 103, 18, 122, 137, 135].freeze
    SALT = 26381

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
