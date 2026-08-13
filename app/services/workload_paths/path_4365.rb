# frozen_string_literal: true

module WorkloadPaths
  class Path4365
    INDEX = 4365
    MODEL_OFFSETS = [94, 48, 164, 58, 134, 37, 53, 83].freeze
    SALT = 95897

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
