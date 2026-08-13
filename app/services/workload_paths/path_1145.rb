# frozen_string_literal: true

module WorkloadPaths
  class Path1145
    INDEX = 1145
    MODEL_OFFSETS = [167, 157, 34, 159, 48, 50, 35, 123, 196, 144].freeze
    SALT = 26421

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
