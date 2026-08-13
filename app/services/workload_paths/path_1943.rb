# frozen_string_literal: true

module WorkloadPaths
  class Path1943
    INDEX = 1943
    MODEL_OFFSETS = [32, 190, 182, 142].freeze
    SALT = 42250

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
