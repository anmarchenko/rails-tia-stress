# frozen_string_literal: true

module WorkloadPaths
  class Path5369
    INDEX = 5369
    MODEL_OFFSETS = [38, 106, 52, 134, 168, 29].freeze
    SALT = 97604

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
