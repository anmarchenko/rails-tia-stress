# frozen_string_literal: true

module WorkloadPaths
  class Path6895
    INDEX = 6895
    MODEL_OFFSETS = [181, 154, 73, 152, 103, 118, 94, 109, 41, 100, 66, 36].freeze
    SALT = 74040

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
