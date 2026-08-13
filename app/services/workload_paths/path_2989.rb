# frozen_string_literal: true

module WorkloadPaths
  class Path2989
    INDEX = 2989
    MODEL_OFFSETS = [160, 103, 69, 188, 119, 45, 51, 123, 148, 190, 18, 26].freeze
    SALT = 83341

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
