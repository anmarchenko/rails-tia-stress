# frozen_string_literal: true

module WorkloadPaths
  class Path3202
    INDEX = 3202
    MODEL_OFFSETS = [1, 91, 111, 148, 190, 37, 33, 20, 12, 81].freeze
    SALT = 34322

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
