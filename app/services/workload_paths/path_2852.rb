# frozen_string_literal: true

module WorkloadPaths
  class Path2852
    INDEX = 2852
    MODEL_OFFSETS = [167, 165, 158, 68, 156, 196, 135, 51, 26].freeze
    SALT = 57808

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
