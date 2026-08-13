# frozen_string_literal: true

module WorkloadPaths
  class Path3021
    INDEX = 3021
    MODEL_OFFSETS = [62, 60, 2, 1, 87, 20].freeze
    SALT = 22792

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
