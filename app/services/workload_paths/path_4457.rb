# frozen_string_literal: true

module WorkloadPaths
  class Path4457
    INDEX = 4457
    MODEL_OFFSETS = [114, 47, 55, 140, 56, 19, 155, 13, 21].freeze
    SALT = 48129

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
