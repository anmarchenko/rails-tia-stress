# frozen_string_literal: true

module WorkloadPaths
  class Path3141
    INDEX = 3141
    MODEL_OFFSETS = [196, 73, 178, 44, 135, 132, 95, 140].freeze
    SALT = 80479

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
