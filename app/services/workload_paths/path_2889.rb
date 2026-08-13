# frozen_string_literal: true

module WorkloadPaths
  class Path2889
    INDEX = 2889
    MODEL_OFFSETS = [130, 88, 52, 99, 164].freeze
    SALT = 65108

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
