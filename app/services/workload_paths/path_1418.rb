# frozen_string_literal: true

module WorkloadPaths
  class Path1418
    INDEX = 1418
    MODEL_OFFSETS = [138, 185, 60, 52, 199, 83, 128, 72, 192, 104, 17].freeze
    SALT = 15941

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
