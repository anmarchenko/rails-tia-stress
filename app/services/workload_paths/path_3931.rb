# frozen_string_literal: true

module WorkloadPaths
  class Path3931
    INDEX = 3931
    MODEL_OFFSETS = [118, 188, 112, 130, 94, 185, 51, 96, 70].freeze
    SALT = 37707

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
