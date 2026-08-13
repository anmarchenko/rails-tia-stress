# frozen_string_literal: true

module WorkloadPaths
  class Path4316
    INDEX = 4316
    MODEL_OFFSETS = [34, 27, 118, 123, 189, 41, 115, 164, 145, 20].freeze
    SALT = 41872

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
