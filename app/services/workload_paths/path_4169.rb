# frozen_string_literal: true

module WorkloadPaths
  class Path4169
    INDEX = 4169
    MODEL_OFFSETS = [132, 96, 51, 73, 168, 119, 50, 113, 85, 188, 40].freeze
    SALT = 24661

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
