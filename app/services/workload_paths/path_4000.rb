# frozen_string_literal: true

module WorkloadPaths
  class Path4000
    INDEX = 4000
    MODEL_OFFSETS = [171, 170, 162, 97, 61, 180, 199, 82, 165, 33, 132].freeze
    SALT = 72559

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
