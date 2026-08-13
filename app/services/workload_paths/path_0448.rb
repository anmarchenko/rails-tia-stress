# frozen_string_literal: true

module WorkloadPaths
  class Path0448
    INDEX = 448
    MODEL_OFFSETS = [111, 47, 161, 182, 124].freeze
    SALT = 39000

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
