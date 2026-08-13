# frozen_string_literal: true

module WorkloadPaths
  class Path1073
    INDEX = 1073
    MODEL_OFFSETS = [138, 81, 90, 28, 96, 71, 70, 72, 88, 130].freeze
    SALT = 93458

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
